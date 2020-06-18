From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Thu, 18 Jun 2020 22:50:25 +0000
Message-ID: <89493.rc442542524@nixpkgs.nixlore.dev>
In-Reply-To: <89493.rc442536277@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev> <89493.rc442536277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#discussion_r442542524
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wait-for-it/default.nix b/pkgs/tools/networking/wait-for-it/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "vishnubob";
> +    repo = "wait-for-it";
> +    rev = "c096cface5fbd9f2d6b037391dfecae6fde1362e";
> +    sha256 = "1k1il4bk8l2jmfrrcklznc8nbm69qrjgxm20l02k01vhv2m2jc85";
> +  };
> +  installPhase = ''

With the current expression, there are multiple implicit phases apart from `installPhase` that are run. First is the expected `unpackPhase` that copies the source to `$NIX_BUILD_TOP`, then comes the `configurePhase` which tries to run `,/configure` (which doesn't make sense here), then the `buildPhase` which tries to run `make` (which again, doesn't make sense here), then `installPhase` and then `fixupPhase` that fixes shebangs in scripts. 
Now that I think about it, leaving it as-is and adding `phases = [ "unpackPhase" "installPhase" "fixupPhase" ];` makes more sense.
