From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs: improve Rust language guide
Date: Thu, 04 Nov 2021 00:43:00 +0000
Message-ID: <141288.rc742453744@nixpkgs.nixlore.dev>
In-Reply-To: <141288.rc741507532@nixpkgs.nixlore.dev>
References: <141288@nixpkgs.nixlore.dev> <141288.rc741507532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141288#discussion_r742453744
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

Sorry I wasn't super clear in my message.
Given the fact that rustc (in the snippet I've given) is passed after natviebuildInputs from rustBuildPackage, I think that the rust compiler used is always the default one. That's what I meant by this doesn't work. You could try testing this by adding a `postConfigure = "echo $(rustc --version)"` and checking the version given. I think it will give us the default rustc version used (1.55 at the moment) and not the one that you passed (latest stable is 1.56).
Let me know if it doesn't make sense. If you have time to test, I would be curious. I should have time to test myself next week in case you are busy.
