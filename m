From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: fix writeRust on darwin
Date: Sat, 13 Nov 2021 10:55:33 +0000
Message-ID: <145704.rc748710841@nixpkgs.nixlore.dev>
In-Reply-To: <145704.rc748648503@nixpkgs.nixlore.dev>
References: <145704@nixpkgs.nixlore.dev> <145704.rc748648503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145704#discussion_r748710841
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -150,10 +150,13 @@ rec {
>        rustcArgs ? [],
>        strip ? true
>    }:
> +  let
> +    darwinArgs = lib.optionals stdenv.isDarwin [ "-L${lib.getLib libiconv}/lib" ];

No, the idea is that `getLib` does the correct thing independently of how the outputs are organized.
