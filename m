From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amber: Fix build
Date: Thu, 22 Apr 2021 00:36:30 +0000
Message-ID: <120126.rc617983259@nixpkgs.nixlore.dev>
In-Reply-To: <120126.patch.a754f10fa081@nixpkgs.nixlore.dev>
References: <120126@nixpkgs.nixlore.dev> <120126.patch.a754f10fa081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120126#discussion_r617983259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/amber/default.nix b/pkgs/tools/text/amber/default.nix
> @@ -15,7 +15,7 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "sha256-opRinhTmhZxpAwHNiVOLXL8boQf09Y1NXrWQ6HWQYQ0=";
>  
> -  buildInputs = lib.optional stdenv.isDarwin Security;
> +  buildInputs = lib.optional stdenv.isDarwin [ libiconv Security ];

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ libiconv Security ];
```
