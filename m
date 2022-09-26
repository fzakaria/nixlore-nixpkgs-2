From: "jakehamilton" <jakehamilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22-05] octoprint: 1.8.1 -> 1.8.3
Date: Mon, 26 Sep 2022 04:03:42 +0000
Message-ID: <192858.c1257443242@nixpkgs.nixlore.dev>
In-Reply-To: <192858@nixpkgs.nixlore.dev>
References: <192858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192858#issuecomment-1257443242
X-GitHub-Login: jakehamilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @gador @mweinelt :wave:

Interestingly, after updating to the latest NixOS 22.05 (this commit) I've found that there's now a syntax error thrown from `pkgs/build-support/fetchsvn/default.nix`.

  View Terminal Output
```
➜ sudo nixos-rebuild build --flake .

building the system configuration...
warning: updating lock file '/home/short/work/config/flake.lock':
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/30b404ddafb52c2bdd613e58dcd3376167fc6f36' (2022-09-25)
  → 'github:nixos/nixpkgs/72783a2d0dbbf030bff1537873dd5b85b3fb332f' (2022-09-25)
error: syntax error, unexpected ELSE, expecting THEN

       at /nix/store/nm2slrv3chgbfdd76h6fw1nq1703fpxg-source/pkgs/build-support/fetchsvn/default.nix:30:7:

           29|       # ../repo (no trunk) -> repo
           30|       else fst path;
             |       ^
           31|
(use '--show-trace' to show detailed location information)
```
I'm not quite sure why it is broken due to the changes from this commit, but only this commit is breaking things. I've tested the previous commits in `nixos-22.05` and they're working fine. If it's unrelated I can file a separate bug. Otherwise I wanted to mention it on this PR.
