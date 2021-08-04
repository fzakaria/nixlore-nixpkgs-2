From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Wed, 04 Aug 2021 12:39:15 +0000
Message-ID: <132617.rc682575668@nixpkgs.nixlore.dev>
In-Reply-To: <132617.patch.d6a34c27a82d@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.patch.d6a34c27a82d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r682575668
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/minimal.nix b/pkgs/build-support/mkshell/minimal.nix
> @@ -0,0 +1,47 @@
> [...]
> +    destination = "/${name}";
> +    text = ''
> +      set -e
> +      unset PATH
> +
> +      for a in $packages; do
> +        export PATH=$a/bin:$PATH
> +      done

You'll also want to set `XDG_DATA_DIRS`, because that's what bash uses to find completion scripts on demand. Stdenv sets it generically since https://github.com/NixOS/nixpkgs/pull/103501, which inspired [devShell](https://github.com/numtide/devshell) to do the same.
