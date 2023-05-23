From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbugs: init at 3.2.3
Date: Tue, 23 May 2023 07:17:14 +0000
Message-ID: <233506.rc1201661074@nixpkgs.nixlore.dev>
In-Reply-To: <233506.patch.cfbff1faffc9@nixpkgs.nixlore.dev>
References: <233506@nixpkgs.nixlore.dev> <233506.patch.cfbff1faffc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233506#discussion_r1201661074
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/openbugs/default.nix b/pkgs/applications/science/machine-learning/openbugs/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +    cd src
> +    cp OpenBUGSCli $out/bin/openbugs
> +    cd ..
> +
> +    cp -r lib $out
> +    cp -r doc $out
> +  '';

stdenv.mkDerivation already handles these phases correctly by default, and the package seems to build successfully with the defaults. We should omit these phase overrides.
