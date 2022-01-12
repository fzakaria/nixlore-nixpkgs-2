From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pyyaml: init at 5.4.1.1
Date: Wed, 12 Jan 2022 12:40:14 +0000
Message-ID: <154755.rc783037422@nixpkgs.nixlore.dev>
In-Reply-To: <154755.patch.0893e3281fa6@nixpkgs.nixlore.dev>
References: <154755@nixpkgs.nixlore.dev> <154755.patch.0893e3281fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154755#discussion_r783037422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyyaml/5.nix b/pkgs/development/python-modules/pyyaml/5.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  nativeBuildInputs = [ cython ];
> +
> +  buildInputs = [ libyaml ];
> +
> +  checkPhase = let
> +    testdir = if isPy27 then "tests/lib" else "tests/lib3";
> +  in ''

Maybe we can remove this if we restrict the package to python2. Is that something we would want to do?
