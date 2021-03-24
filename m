From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: init at 2.1.1
Date: Wed, 24 Mar 2021 11:14:48 +0000
Message-ID: <117447.rc600383619@nixpkgs.nixlore.dev>
In-Reply-To: <117447.patch.87070c714369@nixpkgs.nixlore.dev>
References: <117447@nixpkgs.nixlore.dev> <117447.patch.87070c714369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117447#discussion_r600383619
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/koka/default.nix b/pkgs/development/compilers/koka/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +  executableToolDepends = [ alex ];
> +  testHaskellDepends = [
> +    array base bytestring cond containers directory extra filepath
> +    haskeline hspec hspec-core json mtl parsec process regex-compat
> +    text time
> +  ];
> +  postInstall = ''

You should probably wrap the executable here as well with its run time dependencies. I think we need at least `cmake`, `gcc` and related binutils. 

good way to test is to try and use `koka` inside a `nix-shell --pure -p koka -I nixpkgs=/path/to/nixpkgs`
