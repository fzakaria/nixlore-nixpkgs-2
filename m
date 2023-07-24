From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 24 Jul 2023 18:31:28 +0000
Message-ID: <238378.rc1272613094@nixpkgs.nixlore.dev>
In-Reply-To: <238378.patch.b02e3765e7fc@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.patch.b02e3765e7fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1272613094
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hfst/default.nix b/pkgs/development/python-modules/hfst/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  setupPyBuildFlags = [
> +    "--inplace"
> +  ];
> +
> +  # Package builds but tests fail on Darwin
> +  doCheck = !stdenv.isDarwin;

I've figured out how to fix tests on darwin:
```suggestion
  preCheck = lib.optionalString stdenv.isDarwin ''
    export DYLD_LIBRARY_PATH="${foma}/lib"
  '';
```
