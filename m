From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Mon, 05 Dec 2022 22:54:07 +0000
Message-ID: <200756.rc1040187351@nixpkgs.nixlore.dev>
In-Reply-To: <200756.rc1038656204@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.rc1038656204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1040187351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/janusgraph/unwrapped.nix b/pkgs/servers/nosql/janusgraph/unwrapped.nix
> @@ -0,0 +1,93 @@
> [...]
> +    inherit outputHash;
> +  };
> +in
> +stdenv.mkDerivation ({
> +  inherit pname version src;
> +
> +  installPhase = ''
> +    cp -r $src $out

If we just copy files from $src to $out the package is noop and we just layer a derivation on top of the fetcher.
