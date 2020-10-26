From: "moben" <moben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 26 Oct 2020 21:48:42 +0000
Message-ID: <100655.c716842862@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-716842862
X-GitHub-Login: moben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually there is no `ld.so.cache` as far as I can tell. All nix-built binaries have an `RPATH` that includes all their dependencies. This allows installing multiple versions of the dependencies on the system (but requires a lot of rebuilds).

This also means that normally there are no libraries in the FHS system libdirs, so it really is a rather peculiar setup. The wrapper that is used to launch the steam client adds all paths from the "old" runtime to `LD_LIBRARY_PATH`, which makes library lookup work there.

I did some more testing by replacing proton with a wrapper that adds the runtime directories to `LD_LIBRARY_PATH`, which gets me a lot further, until:
```
No cached sticky mapping in ActivateActionSet.
pressure-vessel-adverb[636]: Failed to open file '/proc/636/task/636/children': No such file or directory
```
which I assume is caused in some way by the double-bwrap setup.

I did also figure out why we get
```
error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```
for all pressure-vessel binaries: `LD_PRELOAD` contains the steam overlay `gameoverlayrenderer.so`. If I clear `LD_PRELOAD` for each command in `_v2-entry-point`, that goes away.

Full logs and all modifications here:
https://gist.github.com/moben/12ba6e8c4735e347f1cde92c17f5183d

Most of this would of course have to be worked around on the NixOS side. I think a workable way would be to add a tmpfs at `/nix/store/glibc<...>/etc/` inside the outer bwrap and write an `ld.so.conf` and `ld.so.cache` there to include the fake FHS and all other relevant directories.

@smcv Maybe it makes sense for pressure vessel to launch proton with an `LD_LIBRARY_PATH` containing all the runtime libdirs, as the host `ld-linux.so` in general can't be expected to know the debian multiarch layout? Or is this already supposed to happen? I did dumb env from my proton wrapper at some point and at least in some invocations, those were missing from `LD_LIBRARY_PATH`.
