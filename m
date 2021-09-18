From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Sat, 18 Sep 2021 09:19:26 +0000
Message-ID: <132617.rc711563687@nixpkgs.nixlore.dev>
In-Reply-To: <132617.rc682575668@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.rc682575668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r711563687
X-GitHub-Login: Mic92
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

I would say minimal with regards to closure size but from that we could support features to make the whole thing practical usable i.e. set `MANPATH`.
