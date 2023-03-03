From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: (re-)disable introspection if no emulator
Date: Fri, 03 Mar 2023 23:46:12 +0000
Message-ID: <219155.rc1125142303@nixpkgs.nixlore.dev>
In-Reply-To: <219155.rc1123071238@nixpkgs.nixlore.dev>
References: <219155@nixpkgs.nixlore.dev> <219155.rc1123071238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219155#discussion_r1125142303
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/at-spi2-core/default.nix b/pkgs/development/libraries/at-spi2-core/default.nix
> @@ -30,11 +32,13 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [
> +    glib

Exactly.  It's required when introspection is disabled, which is why it's needed now and not before.
