From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-msrv: add rustup to propagatedBuildInputs
Date: Tue, 16 Nov 2021 15:38:42 +0000
Message-ID: <146258.rc750401253@nixpkgs.nixlore.dev>
In-Reply-To: <146258.patch.ddb000cb1137@nixpkgs.nixlore.dev>
References: <146258@nixpkgs.nixlore.dev> <146258.patch.ddb000cb1137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146258#discussion_r750401253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-msrv/default.nix b/pkgs/development/tools/rust/cargo-msrv/default.nix
> @@ -37,6 +38,9 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> +  # Depends at run-time on having this in PATH
> +  propagatedBuildInputs = [ rustup ];

Then please use makeWrapper.
