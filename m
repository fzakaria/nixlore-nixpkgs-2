From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: fix writeRust on darwin
Date: Sat, 13 Nov 2021 00:05:52 +0000
Message-ID: <145704.rc748648503@nixpkgs.nixlore.dev>
In-Reply-To: <145704.patch.7111193ee695@nixpkgs.nixlore.dev>
References: <145704@nixpkgs.nixlore.dev> <145704.patch.7111193ee695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145704#discussion_r748648503
X-GitHub-Login: uri-canva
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

I don't understand this, isn't `lib.getLib` supposed to add the `/lib`? It doesn't for some reason.
