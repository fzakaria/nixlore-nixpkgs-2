From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: 902-release-b -> 904-beta-c
Date: Sun, 15 May 2022 17:35:22 +0000
Message-ID: <173164.rc873200819@nixpkgs.nixlore.dev>
In-Reply-To: <173164.patch.403d5ae1a6be@nixpkgs.nixlore.dev>
References: <173164@nixpkgs.nixlore.dev> <173164.patch.403d5ae1a6be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173164#discussion_r873200819
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/j/default.nix b/pkgs/development/interpreters/j/default.nix
> @@ -1,40 +1,42 @@
> [...]
> -  doCheck = true;
> -
> -  # Causes build failure due to warning
> -  hardeningDisable = lib.optional stdenv.cc.isClang "strictoverflow";
> +  platform =
> +    if (stdenv.isAarch32 || stdenv.isAarch64) then "raspberry"
> +    else if stdenv.isLinux then "linux"
> +    else if stdenv.isDarwin then "darwin"

If this piece of code is getting moved around anyway, maybe put the Darwin condition first now? Apparently there is now some M1 support
