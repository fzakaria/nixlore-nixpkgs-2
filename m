From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/darwin: enable tapi support in cctools
Date: Thu, 30 Jul 2020 23:08:51 +0000
Message-ID: <93912.rc463319925@nixpkgs.nixlore.dev>
In-Reply-To: <93912.patch.630f5d30df42@nixpkgs.nixlore.dev>
References: <93912@nixpkgs.nixlore.dev> <93912.patch.630f5d30df42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93912#discussion_r463319925
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -100,6 +100,8 @@ in rec {
>          cp ${cctools_}/bin/$i $out/bin
>        done
>  
> +      cp -d ${darwin.libtapi}/lib/libtapi* $out/lib

Is this actually needed? If so, we will have to regenerate bootstrap tools
