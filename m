From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lexbor: init at 2.2.0
Date: Mon, 11 Sep 2023 14:50:31 +0000
Message-ID: <246613.rc1321674584@nixpkgs.nixlore.dev>
In-Reply-To: <246613.patch.a37831e60778@nixpkgs.nixlore.dev>
References: <246613@nixpkgs.nixlore.dev> <246613.patch.a37831e60778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246613#discussion_r1321674584
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lexbor/default.nix b/pkgs/development/libraries/lexbor/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildPhase = ''
> +    cmake . -DLEXBOR_BUILD_TESTS=ON -DLEXBOR_BUILD_EXAMPLES=ON
> +    make
> +  '';

```suggestion
  cmakeFlags = [] ++ lib.optionals stdenv.hostPlatform.isStatic [
    "-DLEXBOR_BUILD_TESTS=ON"
    "-DLEXBOR_BUILD_EXAMPLES=ON"
  ];
```
