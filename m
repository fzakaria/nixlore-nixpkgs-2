From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Wed, 26 Jul 2023 19:36:20 +0000
Message-ID: <177272.rc1275405917@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1275405917
X-GitHub-Login: infinisil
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

Don't use `types.attrs`, it has poor merge semantics. You can use `types.attrsOf types.raw` or `types.attrsOf types.anything` (see the type docs for the difference), or even better, specify the full type using submodules.
