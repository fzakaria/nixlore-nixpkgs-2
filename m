From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.config.allowUnfreePredicate does not work with flakes
Date: Mon, 22 Apr 2024 06:07:49 +0000
Message-ID: <118115.c2068561389@nixpkgs.nixlore.dev>
In-Reply-To: <118115@nixpkgs.nixlore.dev>
References: <118115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118115#issuecomment-2068561389
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an assertion added in ce87196 which should prevent this:

https://github.com/NixOS/nixpkgs/blob/e6057cfd59f278db3aeb058a4e1e0bcc24696267/nixos/modules/misc/nixpkgs.nix#L385-L392

If a user really wants to externally configure nixpkgs, they can add the module `nixpkgs.nixosModules.readOnlyPkgs` and set `nixpkgs.pkgs`
