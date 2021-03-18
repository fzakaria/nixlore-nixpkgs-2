From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: build it from source
Date: Thu, 18 Mar 2021 16:35:50 +0000
Message-ID: <116758.rc597051409@nixpkgs.nixlore.dev>
In-Reply-To: <116758.patch.739df9658847@nixpkgs.nixlore.dev>
References: <116758@nixpkgs.nixlore.dev> <116758.patch.739df9658847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116758#discussion_r597051409
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
> @@ -1,67 +1,106 @@
> [...]
> +    rev = "${jrubyVersion}";
> +    sha256 = "14zs1xr9rb7ydna7kfr2xvsvgwpm8lr5ngmb8dqgdv1hq687h6wz";
> +  };
> +  # Nixpkgs works by disallowing Internet access in order to enforce
> +  # reproducibility. One way around that however is if your build is already
> +  # binary reproducible, which you can toggle by specifying outputHash.
> +  # We create a maven repository (~/.m2) for use in the build further down.
> +  maven-repository = stdenv.mkDerivation {

Seeking input on how to make this easy to override in overlays, when there's a fixed-output-derivation involved.
