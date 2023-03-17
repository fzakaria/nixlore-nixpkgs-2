From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gupnp_1_6: support cross compilation
Date: Fri, 17 Mar 2023 02:57:47 +0000
Message-ID: <221308.rc1139619191@nixpkgs.nixlore.dev>
In-Reply-To: <221308.patch.d20bb7f9be20@nixpkgs.nixlore.dev>
References: <221308@nixpkgs.nixlore.dev> <221308.patch.d20bb7f9be20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221308#discussion_r1139619191
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gupnp/1.6.nix b/pkgs/development/libraries/gupnp/1.6.nix
> @@ -46,8 +47,8 @@ stdenv.mkDerivation rec {
>    ];
>  
>    mesonFlags = [
> -    "-Dgtk_doc=true"
> -    "-Dintrospection=true"
> +    "-Dgtk_doc=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
> +    "-Dintrospection=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"

gobject-introspection actually works for cross compilation now, just put it in nativeBuildInputs. And if gtk_doc involves running binary for host platform, there is mesonEmulatorHook.
