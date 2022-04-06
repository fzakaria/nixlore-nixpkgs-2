From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rust: bindgen fixes
Date: Wed, 06 Apr 2022 12:16:23 +0000
Message-ID: <167499.rc843875165@nixpkgs.nixlore.dev>
In-Reply-To: <167499.rc843874043@nixpkgs.nixlore.dev>
References: <167499@nixpkgs.nixlore.dev> <167499.rc843874043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167499#discussion_r843875165
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -77,6 +77,7 @@ in
>          pkgsBuildTarget = pkgsBuildTarget // { targetPackages.stdenv = llvmBootstrapForDarwin.stdenv; };
>        });
>        rustfmt = self.callPackage ./rustfmt.nix { inherit Security; };
> +      rustfmt-nightly = self.callPackage ./rustfmt.nix { inherit Security; asNightly = true; };

Yeah I don't like the name too much either. Maybe `rustfmt-as-nightly`?
