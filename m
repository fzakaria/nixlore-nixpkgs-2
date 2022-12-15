From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: remove git from nativeBuildInputs
Date: Thu, 15 Dec 2022 12:28:33 +0000
Message-ID: <206195.rc1049580513@nixpkgs.nixlore.dev>
In-Reply-To: <206195.patch.3cffc19c3703@nixpkgs.nixlore.dev>
References: <206195@nixpkgs.nixlore.dev> <206195.patch.3cffc19c3703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206195#discussion_r1049580513
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -134,6 +131,7 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
>    ];
>  
>    buildInputs = buildInputs
> +    ++ [ cacert ] # FIXME Is this actually needed?

Does this even have an effect when its in buildInputs?
