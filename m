From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Thu, 05 Aug 2021 03:53:35 +0000
Message-ID: <132617.rc683108933@nixpkgs.nixlore.dev>
In-Reply-To: <132617.rc682568811@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.rc682568811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r683108933
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/minimal.nix b/pkgs/build-support/mkshell/minimal.nix
> @@ -0,0 +1,47 @@
> [...]
> +    executable = true;
> +    destination = "/${name}";
> +    text = ''
> +      set -e
> +      unset PATH
> +
> +      for a in $packages; do
> +        export PATH=$a/bin:$PATH

Let's address in follow-up just to have PR focused.
I want to get the majority of it in and we can do fine-tuning after the base derivation is cemented.
