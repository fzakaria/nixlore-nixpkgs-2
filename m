From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs: improve Rust language guide
Date: Tue, 02 Nov 2021 22:32:28 +0000
Message-ID: <141288.rc741507532@nixpkgs.nixlore.dev>
In-Reply-To: <141288.patch.ef2bcab79f2c@nixpkgs.nixlore.dev>
References: <141288@nixpkgs.nixlore.dev> <141288.patch.ef2bcab79f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141288#discussion_r741507532
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -912,6 +912,48 @@ You can try this out by:
> [...]
> +  ];
> +};
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "ripgrep";
> +  version = "12.1.1";
> +  nativeBuildInputs = [
> +    rust-bin.stable.latest.minimal

I'm not sure if that is the properway to do this. Did you test this ?
I've looked into buildRustPackage and there the rustc is passed as a nativeBuildInput, but rustc is passed at the end
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/default.nix#L115
I'm not sure this would actually work.
We need to test to make sure.
