From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Misc Android Fixes
Date: Mon, 20 Feb 2023 06:34:27 +0000
Message-ID: <211799.rc1111508220@nixpkgs.nixlore.dev>
In-Reply-To: <211799.rc1111382331@nixpkgs.nixlore.dev>
References: <211799@nixpkgs.nixlore.dev> <211799.rc1111382331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211799#discussion_r1111508220
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -430,6 +430,14 @@ else let
>          "/bin/sh"
>        ];
>        __propagatedImpureHostDeps = computedPropagatedImpureHostDeps ++ __propagatedImpureHostDeps;
> +    } // lib.optionalAttrs (stdenv.targetPlatform.useAndroidPrebuilt) {

I guess there are few enough users that this isn't warranted. But if you could add a comment

> might work with android as well, but only tested with androidPrebuilt

That would probably help the next person coming along.
