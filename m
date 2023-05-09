From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: disable auditing if it's broken
Date: Tue, 09 May 2023 21:04:57 +0000
Message-ID: <230956.rc1189130758@nixpkgs.nixlore.dev>
In-Reply-To: <230956.rc1189129837@nixpkgs.nixlore.dev>
References: <230956@nixpkgs.nixlore.dev> <230956.rc1189129837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230956#discussion_r1189130758
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -45,7 +45,7 @@
>  , buildFeatures ? [ ]
>  , checkFeatures ? buildFeatures
>  , useNextest ? false
> -, auditable ? true
> +, auditable ? buildPackages.cargo-auditable.meta.broken

oh noo

thank you!
