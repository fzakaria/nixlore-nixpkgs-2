From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/contributing: add lib.optional
Date: Tue, 18 May 2021 10:51:09 +0000
Message-ID: <121251.rc634264942@nixpkgs.nixlore.dev>
In-Reply-To: <121251.rc633168392@nixpkgs.nixlore.dev>
References: <121251@nixpkgs.nixlore.dev> <121251.rc633168392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121251#discussion_r634264942
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -181,6 +181,21 @@
> [...]
> +  instead of
> +
> +  ```nix
> +  buildInputs = if stdenv.isDarw then [ iconv ] else null;
> +  ```
> +
> +  An exception can be made when fixing a important bug without triggering a mass rebuild.
> +  If this is done a follow up pull request _should_ be created to change the code to `lib.optional(s)`.

Maybe «An exception can be made» should be «The latter can be used»?

I often forget how `null` is handled (and I think it might have changed), so a wording reminding which way actually avoids rebuilds would make it clear why `null` is even mentioned.
