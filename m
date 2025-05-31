From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: PCP (Performance Co-Pilot)
Date: Sat, 31 May 2025 21:23:15 +0000
Message-ID: <179676.c2925754172@nixpkgs.nixlore.dev>
In-Reply-To: <179676@nixpkgs.nixlore.dev>
References: <179676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179676#issuecomment-2925754172
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Image](https://github.com/user-attachments/assets/1f26d40d-8a1d-4f4f-991d-8d86c5fb9891)

I've made a working [derivation](https://github.com/andre4ik3/nixpkgs/blob/pcp/pkgs/by-name/pc/pcp/package.nix) and [NixOS module](https://github.com/andre4ik3/nixpkgs/tree/pcp/nixos/modules/services/monitoring/pcp) for PCP, and I plan to upstream it once I get the PCP QA suite implemented as a NixOS test, however there is an issue:

Nixpkgs already [has a `pcp` package](https://github.com/NixOS/nixpkgs/blob/464a6414940441abe5a0523c4d25e6ea90fd2c6e/pkgs/by-name/pc/pcp/package.nix), which is a "peer copy" utility. Upstream has [already run into naming conflicts with Performance Co-Pilot](https://github.com/dennis-tra/pcp/issues/17), and the author suggested `peercp` as an alternate name, so that's what I used in my branch. However as of April 30 [the repo has been archived entirely](https://github.com/dennis-tra/pcp), so maybe it's OK to deprecate that package? It [hasn't been updated](https://github.com/NixOS/nixpkgs/commits/master/pkgs/by-name/pc/pcp/package.nix) [since it was added](https://github.com/NixOS/nixpkgs/commits/571c71e6f73af34a229414f51585738894211408/pkgs/tools/misc/pcp/default.nix?browsing_rename_history=true&new_path=pkgs/by-name/pc/pcp/package.nix&original_branch=master) to Nixpkgs in 2022. I'm not sure how many users it has, but it has more GitHub stars than Performance Co-Pilot -- 1.1k vs 1k. I'm not really sure how to proceed or what the standard procedure is on naming conflicts like this -- CC @MatthewCroughan what do you think?
