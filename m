From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: expose tunable configuration options for integral generation
Date: Fri, 02 Dec 2022 19:41:10 +0000
Message-ID: <202658.rc1038470287@nixpkgs.nixlore.dev>
In-Reply-To: <202658.patch.e8e5cba9414c@nixpkgs.nixlore.dev>
References: <202658@nixpkgs.nixlore.dev> <202658.patch.e8e5cba9414c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202658#discussion_r1038470287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -52,23 +155,44 @@ let
> [...]
> -      "--with-g12-opt-am=3"
> -      "--with-g12dkh-max-am=5"
> -      "--with-g12dkh-opt-am=3"
> -      "--enable-contracted-ints"
> -      "--enable-shared"
> -    ] ++ lib.optional enableFMA "--enable-fma";
> +    preConfigure = with lib.strings; ''
> +      ./autogen.sh

Isn't this automatically invoked in configurePhase?
