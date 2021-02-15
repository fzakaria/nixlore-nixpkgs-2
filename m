From: "JakDar" <JakDar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zap: 2.7.0 -> 2.10.0
Date: Mon, 15 Feb 2021 22:16:09 +0000
Message-ID: <113164.c779471541@nixpkgs.nixlore.dev>
In-Reply-To: <113164@nixpkgs.nixlore.dev>
References: <113164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113164#issuecomment-779471541
X-GitHub-Login: JakDar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on NixOS (which required some fixing (sic)) .

Unfortunately right now first run of `zap` on new machine creates `$HOME/.ZAP` and copies default config (and probably other files)  from `$out/share/xml`. As files in nix store have no write permissions, copied config doesn't have them either, so `zap` fails to edit default config (copied to `$HOME/.ZAP/config.xml`) exiting with error. 
We can still run `zap` with  `sudo`, but that is not an ideal solution. 
Would be glad to accept some hints about how to make default config preserve original file permissions 😉
