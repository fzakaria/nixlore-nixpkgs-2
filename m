From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 21 Jul 2023 12:50:18 +0000
Message-ID: <177272.rc1270640824@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1270640824
X-GitHub-Login: RaitoBezarius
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

```suggestion
    You can use it anyway by ignoring its problems, using one of the
```

install means nothing or few in nixpkgs
