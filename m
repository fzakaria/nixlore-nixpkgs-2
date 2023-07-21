From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 21 Jul 2023 13:33:41 +0000
Message-ID: <177272.rc1270683403@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1270683403
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -115,6 +111,97 @@ let
> [...]
> +      addHandler = problem:
> +        let
> +          handler =
> +            # Try to find an explicit handler
> +            (config.problems.handlers.${pkgName} or {}).${problem.name}
> +            # Fall back, iterating through the matchers
> +            or (
> +              lib.pipe (/*builtins.deepSeq config.problems.matchers*/ config.problems.matchers) [

cleanup the previous attempts if they are not relevant anymore? or add a comment
