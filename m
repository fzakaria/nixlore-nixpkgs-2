From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 06 Jan 2021 14:25:14 +0000
Message-ID: <108562.rc552659798@nixpkgs.nixlore.dev>
In-Reply-To: <108562@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r552659798
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/wrapper.nix b/pkgs/development/interpreters/octave/wrapper.nix
> @@ -0,0 +1,119 @@
> [...]
> +      fi
> +
> +      for f in ${octavePath}/share/*; do
> +          ln -s -t $out/share $f
> +      done
> +
> +      if [ -L "$out/share/octave" ]; then
> +         unlink "$out/share/octave"

Why not `rm`? :)
