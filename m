From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Thu, 22 Dec 2022 15:08:15 +0000
Message-ID: <207108.c1362950710@nixpkgs.nixlore.dev>
In-Reply-To: <207108@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#issuecomment-1362950710
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> I've also copied the nix build to the repo to make it useable by itself. But now I'd not like to have to duplicate the nontrivial Nix here. Something like this could work, but it makes the build opaque to reviewers:
> 
> ```nix
> { fetchFromGitHub
> , callPackage
> }:
> 
> let
>   src = fetchFromGitHub {
>     owner = "ners";
>     repo = "nix-monitored";
>     rev = "58a7a5079618731625ea97008adeedf4aeaf3106";
>     hash = "sha256-owhUujC7zLQ4Nz86ZKHP2OUP6mE1jPhZzVjh6Um/Sck=";
>   };
> in
> callPackage src { }
> ```
> 
> What do you think?

import from derivation isn't allowed in nixpkgs
