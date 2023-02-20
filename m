From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Misc Android Fixes
Date: Mon, 20 Feb 2023 03:02:24 +0000
Message-ID: <211799.rc1111412841@nixpkgs.nixlore.dev>
In-Reply-To: <211799.rc1111382331@nixpkgs.nixlore.dev>
References: <211799@nixpkgs.nixlore.dev> <211799.rc1111382331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211799#discussion_r1111412841
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -430,6 +430,14 @@ else let
>          "/bin/sh"
>        ];
>        __propagatedImpureHostDeps = computedPropagatedImpureHostDeps ++ __propagatedImpureHostDeps;
> +    } // lib.optionalAttrs (stdenv.targetPlatform.useAndroidPrebuilt) {

I can change (and test) that to be android in general if wanted, though it would take me a bit to test it (and make sure stuff works).
