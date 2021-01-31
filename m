From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 31 Jan 2021 14:29:29 +0000
Message-ID: <100655.c770390924@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-770390924
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did what I outlined in my [earlier comment](https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-768319840), making a cache with our graphics drivers and their dependencies in `/run/current-system/sw/etc/ld.so.cache`. I used this path because it was easiest considering NixOS's current structure. I modified our glibc to read that path, and that's why it took me so long to report (due to unforeseen circumstances, I had to rebuild my entire system _twice_). Furthermore, I added the path to steam-runtime-tools and libcapsule.

My results are good progress, but I can't run anything yet. From looking at the log, it seems to build the container just fine, but fails when calling proton. Specifically, the python interpreter wants `libexpat.so.1`, and it fails to find it.

I can think of two things that may cause this:

- Even though I added `/run/current-system/sw/etc/ld.so.cache` to the list of known paths, somehow pressure-vessel-wrap is not placing on it a symlink to soldier's cache. I took a look at the code and couldn't find any problems, but maybe there's some logic error I didn't catch;
- The paths in the cache and the mounting of the soldier files in the container aren't matching. I'll investigate this now, but seems unlikely.

If someone wants to try and find the problem, I'll leave two logs, one with just `CAPSULE_DEBUG=all` and `PRESSURE_VESSEL_VERBOSE=1`, plus another with `LD_DEBUG=all` added as well. The latter is super verbose, I had to upload to Google Drive because GitHub wouldn't accept it, but search for `cannot open shared` and you'll find the error. A few lines before that, there's the cache it looked for and failed.

[Less verbose log](https://github.com/NixOS/nixpkgs/files/5899908/steam.log)
[Verbose log](https://drive.google.com/file/d/1-LILclAxqCxxP0sPmWcDsDPyrayIwCOb/view?usp=sharing)
