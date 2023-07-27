From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Thu, 27 Jul 2023 17:30:02 +0000
Message-ID: <177272.rc1276606990@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc1270640824@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc1270640824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1276606990
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -209,6 +300,59 @@ let
> [...]
> +
> +    ${lib.pipe problems [
> +      (lib.filter ({handler, ...}: handler == "error"))
> +      (builtins.map printProblem)
> +      (lib.concatStringsSep "\n")
> +    ]}
> +
> +    You can install it anyway by ignoring its problems, using one of the

It's the wording all the others use, I just copied it. I'll update it here but leave the others as they are for now.
