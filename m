From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-doc + json-glib: fix cross-compilation
Date: Thu, 08 Apr 2021 18:03:48 +0000
Message-ID: <117914.rc609964755@nixpkgs.nixlore.dev>
In-Reply-To: <117914.rc609225829@nixpkgs.nixlore.dev>
References: <117914@nixpkgs.nixlore.dev> <117914.rc609225829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117914#discussion_r609964755
X-GitHub-Login: Mindavi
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

Fixed. Thanks for the review :)
