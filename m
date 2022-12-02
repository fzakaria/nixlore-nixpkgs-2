From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libint: expose tunable configuration options for integral generation
Date: Fri, 02 Dec 2022 20:02:00 +0000
Message-ID: <202658.rc1038486554@nixpkgs.nixlore.dev>
In-Reply-To: <202658.rc1038470548@nixpkgs.nixlore.dev>
References: <202658@nixpkgs.nixlore.dev> <202658.rc1038470548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202658#discussion_r1038486554
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -52,23 +155,44 @@ let
> [...]
> -      "--enable-shared"
> -    ] ++ lib.optional enableFMA "--enable-fma";
> +    preConfigure = with lib.strings; ''
> +      ./autogen.sh
> +
> +
> +      configureFlagsArray+=(
> +        ${optionalString enableFMA "--enable-fma"}

Correct. Had spaces at some point in the arguments. Is a list again.
