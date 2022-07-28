From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: mesonFlags: specify more targetPrefix'd binaries
Date: Thu, 28 Jul 2022 22:45:24 +0000
Message-ID: <183507.rc932734394@nixpkgs.nixlore.dev>
In-Reply-To: <183507.patch.9f309c879257@nixpkgs.nixlore.dev>
References: <183507@nixpkgs.nixlore.dev> <183507.patch.9f309c879257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183507#discussion_r932734394
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -394,6 +394,20 @@ else let
>  
>              [binaries]
>              llvm-config = 'llvm-config-native'
> +
> +            ${lib.optionalString (stdenv.cc ? bintools && stdenv.cc.bintools.targetPrefix != "") ''

Do we need to check `stdenv.cc.bintools.targetPrefix != ""`?
