From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/contributing: add lib.optional
Date: Mon, 17 May 2021 00:54:53 +0000
Message-ID: <121251.rc633166496@nixpkgs.nixlore.dev>
In-Reply-To: <121251.patch.e86eb6e8e6ef@nixpkgs.nixlore.dev>
References: <121251@nixpkgs.nixlore.dev> <121251.patch.e86eb6e8e6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121251#discussion_r633166496
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -181,6 +181,21 @@
>    rev = "${version}";
>    ```
>  
> +- Filling lists condionally _should_ be done with `lib.optional(s)` instead of using `if cond then [ ... ] else null`.

```suggestion
- Building lists conditionally _should_ be done with `lib.optional(s)` instead of using `if cond then [ ... ] else []`.
```
This is the implementation of optional(s) and will work with list operators (like `++`).
