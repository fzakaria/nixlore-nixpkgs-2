From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird-sequoia: init 91.4.1+1.2.1
Date: Mon, 09 May 2022 13:47:42 +0000
Message-ID: <153590.rc868034565@nixpkgs.nixlore.dev>
In-Reply-To: <153590.patch.27969e5cba37@nixpkgs.nixlore.dev>
References: <153590@nixpkgs.nixlore.dev> <153590.patch.27969e5cba37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153590#discussion_r868034565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/octopus-librnp.nix b/pkgs/tools/security/sequoia/octopus-librnp.nix
> @@ -0,0 +1,43 @@
> [...]
> +  cargoSha256 = "sha256:0d6935xgx7iih7k8mdb3mj6x1zcsghwz7klfrrrrqfr44hzs170d";
> +
> +  # Rust *-sys packages, like nettle-sys, require this to be set.
> +  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
> +
> +  buildInputs = [ openssl sqlite nettle ];
> +
> +  nativeBuildInputs = [ pkg-config cargo rustc llvmPackages.clang capnproto ];

```suggestion
  nativeBuildInputs = [ pkg-config cargo rustc llvmPackages.clang capnproto ];

  buildInputs = [ openssl sqlite nettle ];
```
