From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages_5.chicken: fix cross-compilation
Date: Tue, 09 Nov 2021 14:28:46 +0000
Message-ID: <145194.rc745669240@nixpkgs.nixlore.dev>
In-Reply-To: <145194.rc745655806@nixpkgs.nixlore.dev>
References: <145194@nixpkgs.nixlore.dev> <145194.rc745655806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145194#discussion_r745669240
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/chicken.nix b/pkgs/development/compilers/chicken/5/chicken.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, makeWrapper, darwin, bootstrap-chicken ? null }:
> +{ lib, stdenv, fetchurl, makeWrapper, targetPlatform, hostPlatform, darwin, bootstrap-chicken ? null }:

the code that calls this is 
```
chicken = callPackage ./chicken.nix {
  bootstrap-chicken = self.chicken.override { bootstrap-chicken = null; };
};
```
but removing the null from `boostrap-chicken ? null` didn't  cause a rebuild so i guess its okay
