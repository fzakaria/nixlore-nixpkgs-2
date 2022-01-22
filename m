From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjfx17: init at 17.0.0.1+1
Date: Sat, 22 Jan 2022 11:24:02 +0000
Message-ID: <155746.rc790132634@nixpkgs.nixlore.dev>
In-Reply-To: <155746.rc789416786@nixpkgs.nixlore.dev>
References: <155746@nixpkgs.nixlore.dev> <155746.rc789416786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155746#discussion_r790132634
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/17.nix b/pkgs/development/compilers/openjdk/openjfx/17.nix
> @@ -0,0 +1,116 @@
> [...]
> +        | perl -pe 's#(.*/([^/]+)/([^/]+)/([^/]+)/[0-9a-f]{30,40}/([^/\s]+))$# ($x = $2) =~ tr|\.|/|; "install -Dm444 $1 \$out/$x/$3/$4/$5" #e' \
> +        | sh
> +      rm -rf $out/tmp
> +    '';
> +
> +    outputHashAlgo = "sha256";
> +    outputHashMode = "recursive";
> +    # Downloaded AWT jars differ by platform.

aarch64 is indeed supported b ut has the same hash. I removed the conditional hash.
