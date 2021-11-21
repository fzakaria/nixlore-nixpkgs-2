From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxklavier: support cross-compilation
Date: Sun, 21 Nov 2021 21:04:27 +0000
Message-ID: <146884.rc753853983@nixpkgs.nixlore.dev>
In-Reply-To: <146884.patch.35f13295c40b@nixpkgs.nixlore.dev>
References: <146884@nixpkgs.nixlore.dev> <146884.patch.35f13295c40b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146884#discussion_r753853983
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxklavier/default.nix b/pkgs/development/libraries/libxklavier/default.nix
> @@ -13,14 +13,12 @@ stdenv.mkDerivation rec {
>  
>    patches = [ ./honor-XKB_CONFIG_ROOT.patch ];
>  
> -  outputs = [ "out" "dev" "devdoc" ];
> +  outputs = [ "out" "dev" ] ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];

nit, I think it would be a bit more readable to do something like

```suggestion
  outputs = [ "out" "dev" ] ++ lib.optionals withDoc [ "devdoc" ];
```
where `withDoc ? stdenv.buildPlatform == stdenv.hostPlatform`
