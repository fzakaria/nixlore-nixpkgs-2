From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Wed, 29 Sep 2021 02:11:04 +0000
Message-ID: <137939.rc718094932@nixpkgs.nixlore.dev>
In-Reply-To: <137939.r766131656@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.r766131656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r718094932
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -129,15 +129,13 @@ stdenv.mkDerivation {
> [...]
> -    })
> +    ++ optional (versionAtLeast version "1.61" && versionOlder version "1.71")
> +      (fetchpatch {
> +        url = "https://github.com/boostorg/context/commit/2354eca9b776a6739112833f64754108cc0d1dc5.patch";
> +        sha256 = "067m4bjpmcanqvg28djax9a10avmdwhlpfx6gn73kbqqq70dnz29";
> +        stripLen = 1;
> +        extraPrefix = "libs/context/";
> +      })

Unrelated.

It seems you didn't apply nixfmt.
