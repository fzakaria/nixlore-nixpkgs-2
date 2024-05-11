From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sat, 11 May 2024 13:27:10 +0000
Message-ID: <143820.rc1597448951@nixpkgs.nixlore.dev>
In-Reply-To: <143820.rc1597310320@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev> <143820.rc1597310320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1597448951
X-GitHub-Login: pennae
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

`/nix` would be a bit harsh if the jobserver is not integrated with nix itself (which, for reasons you've mentioned, actually seems like it should better be avoided for time being). `/build-support` though, that we can totally get behind
