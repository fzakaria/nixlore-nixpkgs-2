From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: cargo: Use rustc and cargo built on Build for cross-compiling
Date: Tue, 07 Jun 2022 15:02:38 +0000
Message-ID: <176694.rc891350182@nixpkgs.nixlore.dev>
In-Reply-To: <176694.patch.9ee10432a4b7@nixpkgs.nixlore.dev>
References: <176694@nixpkgs.nixlore.dev> <176694.patch.9ee10432a4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176694#discussion_r891350182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -23,6 +23,7 @@
>  let
>    # Use `import` to make sure no packages sneak in here.
>    lib' = import ../../../build-support/rust/lib { inherit lib; };
> +  fastCross = ((stdenv.buildPlatform == stdenv.hostPlatform) && (stdenv.hostPlatform != stdenv.targetPlatform));

```suggestion
  fastCross = (stdenv.buildPlatform == stdenv.hostPlatform) && (stdenv.hostPlatform != stdenv.targetPlatform);
```

a short comment here wouldn't hurt.
