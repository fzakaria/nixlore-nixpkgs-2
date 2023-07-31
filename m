From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numcpp: init at 2.11.0
Date: Mon, 31 Jul 2023 21:32:20 +0000
Message-ID: <246209.rc1279897553@nixpkgs.nixlore.dev>
In-Reply-To: <246209.patch.83f9448e6439@nixpkgs.nixlore.dev>
References: <246209@nixpkgs.nixlore.dev> <246209.patch.83f9448e6439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246209#discussion_r1279897553
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/numcpp/default.nix b/pkgs/development/libraries/numcpp/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  postInstall = ''
> +    substituteInPlace $out/share/NumCpp/cmake/NumCppConfig.cmake \
> +      --replace "\''${PACKAGE_PREFIX_DIR}/" ""
> +  '';
> +
> +  NIX_CFLAGS_COMPILE="-Wno-error";
> +

```suggestion
  doCheck = true;
```

The check phase needs to be enabled for the tests to actually be run after they're built.
