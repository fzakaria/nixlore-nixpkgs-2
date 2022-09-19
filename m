From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: allow not passing a FOD hash
Date: Mon, 19 Sep 2022 08:46:14 +0000
Message-ID: <190925.rc974000824@nixpkgs.nixlore.dev>
In-Reply-To: <190925.patch.c37add40901f@nixpkgs.nixlore.dev>
References: <190925@nixpkgs.nixlore.dev> <190925.patch.c37add40901f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190925#discussion_r974000824
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -55,20 +55,9 @@ used for [SRI](https://www.w3.org/TR/SRI/) hashes. For example:
> [...]
> -For `cargoHash` you can use:
> -
> -```nix
> -  cargoHash = lib.fakeHash;
> -```
> +Cargo hash is obtained by building the package once without
> +`cargoSha256` or `cargoHash` set. The correct checksum can then be
> +taken from the failed build.

Why did you remove this? PR [#191378](https://github.com/NixOS/nixpkgs/pull/191378/files#diff-99f4eb67c3def9d78bbb9ec86a7dced190f46ee7151c77dcbb15a6a08727a330R483) seems relevant.
