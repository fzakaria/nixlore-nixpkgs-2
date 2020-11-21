From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sat, 21 Nov 2020 20:54:43 +0000
Message-ID: <100655.c731635314@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-731635314
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I'll try to have a look at the logs next week.

Because pressure-vessel-wrap is entering a container that rearranges the filesystem, the error messages can get a bit confusing: it's not always obvious whether the absolute path you see is meant to exist inside the container, outside the container or both. In your case there's an extra layer of container, adding to the confusion.

> I added bind mounts for /* to /run/host/*, as it seemed to try and use the dynamic loader from there for capture-libs?

`/run/host` is not normally meant to exist in the environment from which you ran pressure-vessel-wrap. It is meant to exist in the environment *created by* pressure-vessel-wrap, and contains your `/usr`, `/bin`, `/sbin` and `/lib*`.

I think part of the problem might be that pressure-vessel is assuming that because it sees a library path `/nix/...` on the outside, it should be using `/run/host/nix/...` inside, which is wrong, because `/run/host` only contains `/usr`, `/bin`, `/sbin` and `/lib*`. In the next release this part should be fixed, because we merged <https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/merge_requests/173> (for the benefit of Vulkan layers in `$HOME` or graphics drivers in `/opt`, but it should help you too).

> /usr/lib/pressure-vessel/from-host/bin/pressure-vessel-adverb: No such file or directory

This is not meant to exist outside pressure-vessel's container. It *is* meant to exist inside. You can inspect it by considering what would happen if the temporary copy in `var/tmp-*/` was the root filesystem, with your `/usr` and so on mounted under `/run/host`.

In the mode that creates a temporary copy in `var/tmp-*`, the `pressure-vessel` directory ends up hard-linked into the container's `/usr/lib/pressure-vessel/from-host` (it's set up like that to make it more likely that it can work when we do https://github.com/flatpak/flatpak/issues/3797); in the mode that doesn't, it ends up mounted at `/run/pressure-vessel/from-host` (which Flatpak probably won't let us do).

I'm still not entirely sure why that mode is active for you, but for cross-referencing with the source code and wrapper scripts, it's activated by `--copy-runtime-into` or environment variable `PRESSURE_VESSEL_COPY_RUNTIME_INTO`. It does have the benefit that you can look at the copy in `var/tmp-*`

> I also tried to do some testing with the debugging tools mentioned on https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/tree/master/pressure-vessel#debugging

Sorry, that document might well be out of date - most of the text is from early development before the public release of the scout container runtime, which was itself quite a while before soldier.

You will probably need to run those command-lines from your FHS environment, and add at least `--filesystem=/nix` to all of them, for the same reason you needed it before.

Starting a container with a copy of the host system instead of a runtime is *meant* to still work, but Steam never does that and we don't regularly test it, so it isn't surprising if there have been regressions. The logic for whether we're in Flatpak or not does seem wrong there. Using `--runtime=/path/to/SteamLinuxRuntime_soldier/soldier/files` is more likely to work.
