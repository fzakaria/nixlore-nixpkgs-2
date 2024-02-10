From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv: binaries with capabilities cannot make use of them
Date: Sat, 10 Feb 2024 02:04:09 +0000
Message-ID: <217119.c1936811395@nixpkgs.nixlore.dev>
In-Reply-To: <217119@nixpkgs.nixlore.dev>
References: <217119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217119#issuecomment-1936811395
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may have made some progress on this.  I built `steam-run` with 

```
  steamPackages = recurseIntoAttrs (callPackage ../games/steam { buildFHSEnv = buildFHSEnvChroot; });
```

And then tried to start `.local/share/Steam/steamapps/common/SteamVR/bin/vrstartup.sh` with it.

I removed the `STEAM_RUNTIME` error return from vrstartup.sh, so it would run, but vrcompositor-launcher would fail to load `libcap.so.2` whenever it had `CAP_SYS_NICE` set (presumably due to `LD_LIBRARY_PATH` being ignored).

So I did a `patchelf --set-rpath /lib64 ~/.steam/steam/steamapps/common/SteamVR/bin/linux64/vrcompositor-launcher` and now it seems to work without complaining about caps.

~~However, I still can't get the compositor to do async.  I'm getting "Async support disabled by user setting"~~

Edit: I had to set `"enableLinuxVulkanAsync" : true` in vrsettings, and now I get:

```
Sat Feb 10 2024 02:13:51.352798 [Info] - Enabling async support!
Sat Feb 10 2024 02:13:51.353222 [Error] - Insufficient permission to create high priority queue.
Sat Feb 10 2024 02:13:51.353240 [Error] - Failed to create VkDevice with high priority queue.
Sat Feb 10 2024 02:13:51.353258 [Error] - Disabling async support and retrying.
```

So, possibly no better than with bwrap.

`pscap` shows

```
1     151086 [me]       vrcompositor *      sys_nice @ +
```
