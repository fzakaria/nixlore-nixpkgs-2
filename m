From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Fri, 14 Apr 2023 17:24:10 +0000
Message-ID: <201027.rc1167108664@nixpkgs.nixlore.dev>
In-Reply-To: <201027.rc1167075164@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev> <201027.rc1167075164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#discussion_r1167108664
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/engine-artifacts/default.nix b/pkgs/development/compilers/flutter/engine-artifacts/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +              variants = lib.genAttrs [ "debug" "profile" "release" ] (variant: [
> +                linux-flutter-gtk
> +              ]);
> +            });
> +      };
> +    };
> +
> +  mkArtifactDerivation = { platform ? null, variant ? null, archive, ... }@args:

Some artifacts are not unique to any platforms or build variants (see [here](https://github.com/NixOS/nixpkgs/blob/62e50080f39560183c57aa184bf03e47a341444c/pkgs/development/compilers/flutter/engine-artifacts/default.nix#L103)).
