From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs: improve Rust language guide
Date: Wed, 03 Nov 2021 13:14:08 +0000
Message-ID: <141288.rc741923174@nixpkgs.nixlore.dev>
In-Reply-To: <141288.rc741507532@nixpkgs.nixlore.dev>
References: <141288@nixpkgs.nixlore.dev> <141288.rc741507532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141288#discussion_r741923174
X-GitHub-Login: ghost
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

> I'm not sure if that is the properway to do this. Did you test this ?

Good question. I tried smoke testing and noticed it did begin compiling but I did not verify the final result.

I am also having trouble testing now:
```
 nix-build default.nix 
/nix/store/p6hsrqpm4r8c7m1mks53lcn1p0i7mvpl-ripgrep-12.1.1
```
Given, these concerns I'd say to revert 2b6e40d and create a new issue to capture showing how to use an overlay in a derivation.

Could you share a snippet or a bit more context about showing how to use an overlay in a derivation? I was a bit unsure about that. Thanks!
