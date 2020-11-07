From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: default name to "" when root isn't a path in developPackage
Date: Sat, 07 Nov 2020 13:28:54 +0000
Message-ID: <103063.rc519177622@nixpkgs.nixlore.dev>
In-Reply-To: <103063.rc519167183@nixpkgs.nixlore.dev>
References: <103063@nixpkgs.nixlore.dev> <103063.rc519167183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103063#discussion_r519177622
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -230,7 +230,7 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
>      # build that package.
>      developPackage =
>        { root
> -      , name ? builtins.baseNameOf root
> +      , name ? if builtins.typeOf root == "path" then builtins.baseNameOf root else ""

Ah, email response doesn't work for review comments. My response is below
