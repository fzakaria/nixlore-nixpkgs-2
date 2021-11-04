From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs: improve Rust language guide
Date: Thu, 04 Nov 2021 15:17:41 +0000
Message-ID: <141288.rc742939772@nixpkgs.nixlore.dev>
In-Reply-To: <141288.rc741507532@nixpkgs.nixlore.dev>
References: <141288@nixpkgs.nixlore.dev> <141288.rc741507532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141288#discussion_r742939772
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

I took a project where I could use buildRustPackage, I added the overlay as a nativeBuildInput, then I added in the `postConfigure = "echo $(rustc --version)";` and I verified that it was 1.56 and not 1.55.
