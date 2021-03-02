From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Tue, 02 Mar 2021 02:14:50 +0000
Message-ID: <114024.c788522589@nixpkgs.nixlore.dev>
In-Reply-To: <114024@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#issuecomment-788522589
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did the following hack which I think _should_ be equivalent

I don't think it is, the `steam-runtime-system-info` is managed by steam and should be in `~/.steam/root/steamapps/common/SteamLinuxRuntime_soldier/pressure-vessel/bin`. Run it like so:
```sh
steam-run ~/.steam/root/steamapps/common/SteamLinuxRuntime_soldier/pressure-vessel/bin/steam-runtime-system-info
```
From your logs, the only problem I can find is that the 32 bit nvidia ICD fails to load, which is because I think I forgot to apply the edit that created it from a previous version. But that should only matter for 32 bit games. And regardless of that, I've just noticed the same error on my machine, and 32 bit games still work.

I'm going to add the ICD tomorrow (it's late where I live). The last things we can try are looking at proton's log with `WINEDEBUG=+loaddll` and deleting the game's prefix in `~/.steam/root/steamapps/compatdata/<App id>`. The latter helped me in the past with DXVK errors, but that was early on and with a different compatibility strategy. As a last resort, running with `LD_DEBUG=all` and looking at the proton log near the failure might yield some answers.
