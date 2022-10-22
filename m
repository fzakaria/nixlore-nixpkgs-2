From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: add a script to disable breaking updates
Date: Sat, 22 Oct 2022 19:50:08 +0000
Message-ID: <197248.c1287897374@nixpkgs.nixlore.dev>
In-Reply-To: <197248@nixpkgs.nixlore.dev>
References: <197248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197248#issuecomment-1287897374
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > To test check the settings.json ex `.config/discordcanary/settings.json` before and after running `NIXPKGS_ALLOW_UNFREE=1 nix run --impure "github:Artturin/nixpkgs/discord-disable-breaking-updates#discord-canary.disableBreakingUpdates"`
> 
> I was more so referring to testing that older host versions then run properly, however yeah that should be good enough.

```bash
# verify that there's no SKIP_HOST_UPDATE in settings.json and if there is then remove it and the last ','
# 7b38cb118ce is one commit before discord-canary: 0.0.139 -> 0.0.140
NIXPKGS_ALLOW_UNFREE=1 nix run "github:nixos/nixpkgs/7b38cb118ce#discord-canary" --impure
# observe that discord cannot start
NIXPKGS_ALLOW_UNFREE=1 nix run --impure "github:Artturin/nixpkgs/discord-disable-breaking-updates#discord-canary.disableBreakingUpdates"
NIXPKGS_ALLOW_UNFREE=1 nix run "github:nixos/nixpkgs/7b38cb118ce#discord-canary" --impure
# observe that discord starts
