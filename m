From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Wed, 06 Jan 2021 20:47:26 +0000
Message-ID: <108598.c755670606@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-755670606
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copied from previous thread, to limit off-topic discussion:

I don't think it's realistic to implement what I say below, but I think it's an interesting idea. This is more about determining the viability of Nix as a commercial packaging format; obviously I'm a NixOS fanboy, so take everything I say with a grain of salt:

If steam used nix as its packaging format, then all of these runtime iterations would be irrelevant. Nix closures are pure and isolated by default, so you can use many incompatible library combinations (even within a single process). Game creators would have to create a nix expression, but you can make templates to make the common scenarios pretty easy. With that nix-expression, they can `nix-copy-closure` the build outputs to some binary cache; and the game+version, system, build-dependencies can be referenced by the `.drv` produced. Clients wouldn't have access to the underlying repositories, so there's no additional vectors of retrieving game source code, but a binary version would be able to be downloaded from the cache. For clients, the steam client could just do `nix-store --realise xxx.drv` to "rehydrate"/download the game+dependencies for a platform. This would even work on mac and windows (with mingw toolchain).

You may have to implement some crazy huge ACL on the binary cache  to prevent people from downloading games they don't own (however, this would be a valid concern even without nix, and I assume steam has some drm baked into the games it distributes.) The usage of nix would solve all of the dependency issues in [the goals.md](https://github.com/ValveSoftware/steam-runtime/blob/master/doc/goals.md). Even solves very difficult issues like:
> some games bundle a private copy of libgcc_s.so.1 or libstdc++.so.6, and Mesa graphics drivers also depend on those libraries. If the game's bundled copy is older than the version that the user's Mesa graphics driver requires, the game will crash or otherwise fail to work.

where nix packages will only reference unique nix-store paths, so can actually load many versions of a library at the same time. It also makes what's on the host's system irrelevant (outside of video drivers and a few exceptions, but scope is mitigated).

For the security concerns, you will still probably need something like bubblewrap to limit the runtime environment of the games+scripts. But at least at the point, you're only using bubblewrap to isolate the semi-untrusted code from the user's environment, instead of trying to manifest a runtime environment.

Obviously, not everything is wonderful, there's a few other real-world concerns:
 - Curation of more toolchains/libraries than what nixpkgs provides (possibly to the point of being a mini-distro). However, patching was mentioned in the goals.md, so I assume this is already being done in some capacity.
 - Added complexity to game delivery. Now studios will have to know some Nix, this pain can be mitigated with documentation and templates, but I assume that most games are duct-taped together for their builds which wouldn't do too well in a sandboxed and offline envrionment.
 - Need new ways of debugging client environment to reproduce runtime issues. This should make it easier as you can do `nix-store --query --requisites <store-path>` to get all of the runtime dependencies
 - Code ownership of nix expression, and liability of game issues.

And then there's the concerns with Nix in general:
 - Nix is still a small community, so it's hard to find domain experts.
 - Onboarding to Nix is painful, with a steep learning curve, and relatively small amount of documentation.
 - Rebuilds. Changing one dependency will cause the `.drv` to change for all games which include it as a dependency. This helps when determining when a change broke something as the changes [in nixpkgs at least] are version controlled, but it also means that you will have to rebuild all down stream dependencies as well.

I did a break-down of the [goals](https://github.com/ValveSoftware/steam-runtime/blob/master/doc/goals.md) as if nix was used as the underlying package format:
| Goal | Nix supported | Nix unsupported | Comments |
| --- | --- | --- | --- |
| Old games continue to work | X | | Nix expressions would have to be "backported" to older titles, or legacy behavior would be preserved through older proton versions |
| i386 games continue to work on i386-capable hosts | X | | `i686-linux` is a "2nd tier"(unofficial) platform. We don't have much CI around this platform, but there are some hydra jobsets (IIRC). Either way, there's nothing preventing i386-linux to be built from source. `x86_64-linux` to `i686-linux` can be cross-compiled with `pkgsi686Linux.<pkg>` |
| Games are deployed through steampipe | | | Not sure of the implications. Nix is a c++ codebase, so it may be possible to link directly against it and make the steam client "nix-aware". `nix build` is able to show download progress, so likely plausible. |
| Games developed in an impure scout environment continue to work | X | | There's no guarentee that this scenario will work in previous or current paradigms. Nix can be leveraged with the use of `patchelf` to modify the binaries to reference known-good library versions, but would require manual intervention on behalf of steam or game developer to do this packaging. |
| Host system doesn't need uncommon packages installed | X | | Probably the best use case for Nix, as all dependencies are captured within the `.drv` mentioned above. Nix store paths are unique, so shared dependencies only need to be downloaded once across all games (assuming dependencies are from the same package set. If they differ, then you wouldn't want them shared anyway). |
| Open-source (Mesa) graphics drivers continue to work | X | | Graphics libraries in NixOS are mounted at `/run/opengl-driver/`, native nix-packages are patched to include it in the elf's RUNPATH. Nixpkgs' steam-wrapper currently exports it on `LD_LIBRARY_PATH` |
| Proprietary (NVIDIA) graphics drivers continue to work | X | | See above, Nvidia use is also captured |

## New goals
| Goal | Nix supported | Nix unsupported | Comments |
| --- | --- | --- | --- |
| New runtimes | X | | Nix would also support not using runtimes at all, but dependencies would have to be pinned to major versions. "Runtimes" could just be overlays with certain packages available, e.g. `overlays = [ steam_sniper_overlay ];`. Dependencies could also be pinned to patch version numbers, but this would be at the cost of hardrive space. Maintenance of the package set would be easier if there was less pinning, and patching would be less likely as you would have the latest of a given major version. Within nixpkgs, pinning is only done on an "as needed" basis (e.g. `ansible_2_9` which has breaking changes between minor versions, while we maintain relevant `gcc` major versions, as those may have breaking changes for some builds). EOL or obsolete libraries are generally removed, and this may be one area of significant maintenance for a steam overlay, however, at least this dependency tree is captured in some regard in a reproducible way. |
| Games can be built in a container | X | | Nix does sandboxed builds by default in linux |
| Games run in a predictable, robust environment | X | | Nix doesn't care about the host's system, nix packages are "hermetic" in this regard. |
| Games that inappropriately bundle libraries work anyway | X | | This would have to be captured in the nix expression, but do-able | Games don't all have to use the same runtime | X | | Nix only cares about store paths, runtimes can be an abstraction on top of nix |
| Steam client runs in a predictable environment | X | | See, above. Nix doesn't care about the host system. |
| Steam client can use a newer runtime | X | | Nix doesn't care about the host system |
| New runtimes can be supported for multiple years | X (reasonable if curating just major versions of libraries) | X (unreasonable if you want to continue "runtime" paradigm with reasonable amount of man-hours)  | In the non-runtime world, packages would just have to reference packages like `SDL_1` vs `SDL_2`, but the version variants can easily apply security packages through `patches` attr, and this would propagate to all packages referring to it. In the current workflow, it mentions that it would just use the system's libraries, but there's no guarantee that it's more secure. |
| New runtimes do not require newest host system | X | | Nix doesn't care about the host system. |
| New runtimes do not require rebuilding everything | X | | NixOS release channel + overlay. The "runtime" iteration would be shortened to 6 months, but if most packages are pinned to major versions in an overlay, this is mitigated. |
| New runtimes do not require extensive patching | X | | Should only need to do security patches (if not already applied). And maintain overlay with pinned major versions of packages not available. |
| New runtimes work on future hardware | X | | Through `/run/opengl-driver/` or similar mechanism of limited runtime impurity |
| i386 games work on non-i386 hosts | X | | `pkgsi686Linux` overlay allows this. |
| Game data is easy to sync and delete | | | Would have to be done through bubblewrap or something similar to have limited access to certain files/directories. |
| Steam can be installed in a cross-distro way | X | | Nix doesn't care about the host system. |
| Steam can be installed unprivileged | X | | Nix supports unprivileged installation. Scripts which require to be ran as root would need bwrap'ed in a new userspace to isolate privilege escalation in the host machine |
| Steam client cannot accidentally break the system | | | Nix store is mounted as read-only, so virus/backdoors will not be able to inject themselves into anything that is likely to be ran without privilege escalation and some additional work to mount the store as write-able. Bubblewrap would need to be used to isolate "malicious" runtime behavior files that live outside the nix store. |
| Games cannot accidentally break the system | | | Same as above |
| Security boundary between desktop and Steam client | | | Same as above. |
| Security boundary between desktop and games | | | Same as above |
| Security boundary between Steam client and games | | | Same as above |
