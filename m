From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: (re-)disable introspection if no emulator
Date: Thu, 02 Mar 2023 12:59:04 +0000
Message-ID: <219155.rc1123059875@nixpkgs.nixlore.dev>
In-Reply-To: <219155.patch.e1bd8afb0794@nixpkgs.nixlore.dev>
References: <219155@nixpkgs.nixlore.dev> <219155.patch.e1bd8afb0794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219155#discussion_r1123059875
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsoup/default.nix b/pkgs/development/libraries/libsoup/default.nix
> @@ -15,8 +15,13 @@
> [...]
>  , sqlite
>  , glib-networking
> +, buildPackages
> +, withIntrospection ? stdenv.hostPlatform.emulatorAvailable buildPackages
> +, withVala ? withIntrospection
>  }:
>  
> +assert withVala -> withIntrospection;

Same for `withVala`, I do not really foresee anyone wanting to enable introspection but disable Vala.
