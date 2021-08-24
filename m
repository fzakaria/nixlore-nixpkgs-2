From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: switch to pname + version
Date: Tue, 24 Aug 2021 13:51:34 +0000
Message-ID: <135529.rc694871151@nixpkgs.nixlore.dev>
In-Reply-To: <135529.patch.bb2195af9da2@nixpkgs.nixlore.dev>
References: <135529@nixpkgs.nixlore.dev> <135529.patch.bb2195af9da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135529#discussion_r694871151
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -32,7 +32,8 @@ let
>  in
>  
>  stdenv.mkDerivation {
> -  name = "harfbuzz${optionalString withIcu "-icu"}-${version}";
> +  name = "harfbuzz${optionalString withIcu "-icu"}";

Maybe `pname`?

```suggestion
  pname = "harfbuzz${optionalString withIcu "-icu"}";
```
