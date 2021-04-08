From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-doc + json-glib: fix cross-compilation
Date: Thu, 08 Apr 2021 02:40:14 +0000
Message-ID: <117914.rc609225829@nixpkgs.nixlore.dev>
In-Reply-To: <117914.patch.8e14bce57181@nixpkgs.nixlore.dev>
References: <117914@nixpkgs.nixlore.dev> <117914.patch.8e14bce57181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117914#discussion_r609225829
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/json-glib/default.nix b/pkgs/development/libraries/json-glib/default.nix
> @@ -14,11 +14,14 @@
>  , gnome3
>  }:
>  
> +let
> +  isCross = stdenv.buildPlatform != stdenv.targetPlatform;

I would make a `withIntrospection ? stdenv.buildPlatform != stdenv.targetPlatform` parameter and use that instead. I think it was down this way elsewhere FWIW, and it's a bit more self-documenting.
