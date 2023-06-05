From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cctools-llvm: init at 11.1.0-973.0.1
Date: Mon, 05 Jun 2023 21:54:13 +0000
Message-ID: <234859.rc1218634812@nixpkgs.nixlore.dev>
In-Reply-To: <234859.patch.df7487ff174e@nixpkgs.nixlore.dev>
References: <234859@nixpkgs.nixlore.dev> <234859.patch.df7487ff174e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234859#discussion_r1218634812
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -651,7 +651,7 @@ rec {
>          darwin = super.darwin.overrideScope (_: _: {
>            inherit (darwin) dyld ICU Libsystem Csu libiconv rewrite-tbd;
>          } // lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) {
> -          inherit (darwin) binutils binutils-unwrapped cctools;
> +          inherit (darwin) binutils binutils-unwrapped cctools cctools-port;

```suggestion
          inherit (darwin) binutils binutils-unwrapped cctools-port;
```

Looks like we can drop cctools because it's just `cctools-port` anyway.
