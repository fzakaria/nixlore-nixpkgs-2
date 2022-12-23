From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing-python.nix: Help users who need specialArgs
Date: Fri, 23 Dec 2022 17:44:08 +0000
Message-ID: <207441.rc1056520488@nixpkgs.nixlore.dev>
In-Reply-To: <207441.patch.d9283c04d539@nixpkgs.nixlore.dev>
References: <207441@nixpkgs.nixlore.dev> <207441.patch.d9283c04d539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207441#discussion_r1056520488
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -1,18 +1,26 @@
> [...]
>  , pkgs ? import ../.. { inherit system config; }
>    # Use a minimal kernel?
>  , minimal ? false
>    # Ignored
>  , config ? { }
>    # !!! See comment about args in lib/modules.nix
> -, specialArgs ? { }
> +, specialArgs ? throw "legacy - do not use, see error below"

The default is dead code, as it is not used in the file, but a default is needed for the custom error message below to apply.
