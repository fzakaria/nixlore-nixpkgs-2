From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gupnp_1_6: support cross compilation
Date: Sun, 26 Mar 2023 14:16:57 +0000
Message-ID: <221308.rc1148566236@nixpkgs.nixlore.dev>
In-Reply-To: <221308.patch.d20bb7f9be20@nixpkgs.nixlore.dev>
References: <221308@nixpkgs.nixlore.dev> <221308.patch.d20bb7f9be20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221308#discussion_r1148566236
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gupnp/1.6.nix b/pkgs/development/libraries/gupnp/1.6.nix
> @@ -36,6 +37,8 @@ stdenv.mkDerivation rec {
>      gobject-introspection
>      vala
>      gi-docgen
> +  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +    mesonEmulatorHook

i'm able to build this without mesonEmulatorHook
