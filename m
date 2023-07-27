From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Thu, 27 Jul 2023 17:34:57 +0000
Message-ID: <177272.rc1276611388@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc1275405917@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc1275405917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1276611388
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -278,6 +421,8 @@ let
>      unfree = bool;
>      unsupported = bool;
>      insecure = bool;
> +    # This is checked in more detail further down
> +    problems = attrsOf attrs;

We are not using the module system so there is never going to be any merging, but fixed anyway. Specifying the full type using submodules does not help because we are not really using the module system.
