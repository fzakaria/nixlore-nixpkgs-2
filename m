From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sun, 19 May 2024 21:53:17 +0000
Message-ID: <143820.rc1606108762@nixpkgs.nixlore.dev>
In-Reply-To: <143820.rc1597310320@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev> <143820.rc1597310320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1606108762
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1355,6 +1355,30 @@ name="/nix/store/9s9r019176g7cvn2nvcw41gsp862y6b4-coreutils-8.24"
> [...]
> + - If no global jobserver is available, runs `<command> <defArgs> <args>` instead.
> +
> +\<command\>, \<defArgs\> and \<args\> may be more than one shell word each, hence they are separated by
> +`----`. \<command\> and \<defArgs\> may not contain `----`. Each set except \<command\> may be empty,
> +but separators must always be given.
> +
> +**Note**:
> +The global jobserver must be bound to `/jobserver` in the Nix sandbox to be found by this function.

Last commit performs the move under `/build-support/jobserver`
