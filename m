From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: reference sourceRoot in description of srcs
Date: Tue, 05 Oct 2021 06:49:54 +0000
Message-ID: <140396.rc721937008@nixpkgs.nixlore.dev>
In-Reply-To: <140396.rc721628164@nixpkgs.nixlore.dev>
References: <140396@nixpkgs.nixlore.dev> <140396.rc721628164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140396#discussion_r721937008
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -373,7 +373,7 @@ Additional file types can be supported by setting the `unpackCmd` variable (see
>  
>  ##### `srcs` / `src` {#var-stdenv-src}
>  
> -The list of source files or directories to be unpacked or copied. One of these must be set.
> +The list of source files or directories to be unpacked or copied. One of these must be set. Note that if you use `srcs`, you should also set `sourceRoot` or `setSourceRoot`.

Haha, it's true. I'm not even really sure how to use this, I just set it to `"."`. You are probably right, and the generic builder should do something more intelligent with `srcs` / `sourceRoot`. But I don't have the time to figure this out, and writing a PR to the docs was easier :sweat_smile:
