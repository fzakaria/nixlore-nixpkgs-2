From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsyscall: init at 0.0.3
Date: Mon, 22 Nov 2021 14:51:23 +0000
Message-ID: <145809.rc754350733@nixpkgs.nixlore.dev>
In-Reply-To: <145809.patch.c0475f4db400@nixpkgs.nixlore.dev>
References: <145809@nixpkgs.nixlore.dev> <145809.patch.c0475f4db400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145809#discussion_r754350733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsyscall/default.nix b/pkgs/development/libraries/librsyscall/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +  sourceRoot = "source/c";
> +
> +  # librsyscall builds some static bootstrap binaries;
> +  # both static and dynamic libraries will be installed, which is fine.
> +  dontDisableStatic = true;
> +
> +  buildInputs = [ autoreconfHook pkg-config glibc glibc.static ];

```suggestion
 nativeBuildInputs = [ autoreconfHook pkg-config ];

  buildInputs = [ glibc glibc.static ];
```
