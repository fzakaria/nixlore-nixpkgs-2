From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run `getcap` in steam-run (symbol lookup error: getcap: undefined symbol: cap_get_nsowner)
Date: Thu, 30 Jul 2020 16:33:56 +0000
Message-ID: <92795.c666510669@nixpkgs.nixlore.dev>
In-Reply-To: <92795@nixpkgs.nixlore.dev>
References: <92795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92795#issuecomment-666510669
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the issue, I am now able to run the regular vrstartup.sh from steam-run without any popup after setting the cap manually (automatic setcap via SUID wrappers doesn't work because of https://github.com/NixOS/nixpkgs/issues/69338).

It does not fix the issue in Steam itself though oddly, not even when Steam is run from within `steam-run`. 

Which are those "other things" your patch breaks? I was able to run SteamVR and Beat Saber without any issue (well, none that I didn't have before).

As for your shared library issue, that's fixed by #55973.
