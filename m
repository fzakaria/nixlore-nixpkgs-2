From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: remove git from nativeBuildInputs
Date: Thu, 15 Dec 2022 13:59:28 +0000
Message-ID: <206195.rc1049671950@nixpkgs.nixlore.dev>
In-Reply-To: <206195.rc1049580513@nixpkgs.nixlore.dev>
References: <206195@nixpkgs.nixlore.dev> <206195.rc1049580513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206195#discussion_r1049671950
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -134,6 +131,7 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
>    ];
>  
>    buildInputs = buildInputs
> +    ++ [ cacert ] # FIXME Is this actually needed?

@Mic92 asked the other way around, what should having it in nativeBuildInputs achieve?

AFAIK, the only distinction made is when cross-compiling where nativeBuildInputs are expected to run on the host while buildInputs are for the target.

Since you're here, do you know whether some rust packages need this env var to build a usable package? (Especially w.r.t. internet-facing ones.)
