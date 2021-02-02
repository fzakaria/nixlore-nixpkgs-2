From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 02 Feb 2021 19:23:04 +0000
Message-ID: <100655.c771910601@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-771910601
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also: you've written `~/.steam/root/steamapps/SteamLinuxRuntime_soldier/pressure-vessel`, it should probably be `~/.steam/root/steamapps/common/SteamLinuxRuntime_soldier/pressure-vessel/` (missed the `common` folder)

Yes, that's correct, my bad.

> /bin/sh: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory

I believe that's a mistake I found about 2 hours after sending the instructions here. If you ask Steam to verify soldier's files, rebuild steam-runtime-tools, and copy all three results again, it _should_ go away with the current version.

> lsusb: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory

This is interesting, I had not seen this error with `lsusb`. I think what's happening here is that its using regular nix glibc for `lsusb` for some reason, and ignoring the cache due to that. Try and do the same thing I recommended for ashkitten above first, and if that doesn't solve it, could you run Steam like this?

```sh
LD_DEBUG=all CAPSULE_DEBUG=all PRESSURE_VESSEL_VERBOSE=1 steam 2>&1 | tee ~/steam.log
```

This will generate a lot of output, and capture it to `~/steam.log`, which I ask that you send here. Also, expect Steam to be slower with this command, and expect Github to find the file too large, so you'll probably need to send a link to a cloud service like I did before.

Edit: I should also probably clarify that these errors about `libstdc++.so.0` are due to Steam preload of `gameoverlayrenderer.so`, and that, since every package build from my nixpkgs (anything you have globally, for example) uses a glibc that knows `/run/current-system/sw/etc/ld.so.cache`, and therefore should find the library. So, if it isn't the problem I already fixed, it's most likely another issue with my build of pressure-vessel.
