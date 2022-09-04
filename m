From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppreference-doc: init at 2022.07.30
Date: Sun, 04 Sep 2022 08:53:52 +0000
Message-ID: <188549.rc962276717@nixpkgs.nixlore.dev>
In-Reply-To: <188549.patch.db48e5175ffd@nixpkgs.nixlore.dev>
References: <188549@nixpkgs.nixlore.dev> <188549.patch.db48e5175ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188549#discussion_r962276717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/cppreference-doc/default.nix b/pkgs/development/misc/cppreference-doc/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  in fetchurl {
> +    url = "https://github.com/PeterFeicht/${pname}/releases/download/v${ver}/html-book-${ver}.tar.xz";
> +    sha256 = "sha256-cfFQA8FouNxaAMuvGbZICps+h6t+Riqjnttj11EcAos=";
> +  };
> +
> +  buildCommand = ''
> +    local outdir=$out/share/cppreference/doc/html
> +    mkdir -p $outdir

Since we are only unpacking this can entirely be done in fetchurl and postFetch.
