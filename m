From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c2ffi: init at 2021-06-16
Date: Sun, 20 Jun 2021 15:47:48 +0000
Message-ID: <119564.rc654953947@nixpkgs.nixlore.dev>
In-Reply-To: <119564.patch.aaeb941fcc28@nixpkgs.nixlore.dev>
References: <119564@nixpkgs.nixlore.dev> <119564.patch.aaeb941fcc28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119564#discussion_r654953947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/c2ffi/default.nix b/pkgs/development/tools/misc/c2ffi/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    llvmPackages.llvm
> +    llvmPackages.clang
> +    llvmPackages.libclang
> +  ];
> +
> +  # This isn't much, but...
> +  doInstallCheck = true;
> +  installCheckPhase = "$out/bin/c2ffi --help 2>&1 >/dev/null";

```suggestion
  installCheckPhase = ''
    $out/bin/c2ffi --help 2>&1 >/dev/null
  '';
```
