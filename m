From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Tue, 02 Mar 2021 17:00:46 +0000
Message-ID: <114024.c789058345@nixpkgs.nixlore.dev>
In-Reply-To: <114024@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#issuecomment-789058345
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't find the following in your config

I actually removed those because I saw `programs.steam.enable = true;` enable them, or so I thought. I put them back and it made no difference.

> Plus, they all seem to be related to Steam's overlay, which, to my understanding, we don't have control over, other than enable/disable in Steam.

I tried disabling my steam overlay but it didn't change anything sadly.

> I think you might have tried this, but is older proton also not working? 5.0 and downward, 5.9-GE-8-ST if you want to test with GloriousEggroll's version.

I tested all the way down to Proton 5.0 previously. I just tested and was able to run Modern Warfare 2 with Proton 4.11 and under actually. Looking at the change log, I suspect this is because proton 5.0 made DXVK the default for Direct3D 9 games (which MW2 probably is seeing as it came out in 2009) and that it used WINED3D before that (the game runs in proton 5.0 with `PROTON_USE_WINED3D=1` but not any later proton version).

> Also, just as a sanity check, do vulkaninfo and steam-run vulkan-info point to anything problematic?

Doesn't look like it, I just ran both and diff'd the output:
```
❯ diff vki1.txt vki2.txt
840c840
< 		budget = 7581990912 (0x1c3ec0000) (7.06 GiB)
---
> 		budget = 7594573824 (0x1c4ac0000) (7.07 GiB)
```
