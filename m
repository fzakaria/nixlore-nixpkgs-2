From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: add stripExclude
Date: Tue, 28 Feb 2023 21:59:17 +0000
Message-ID: <218783.rc1120839539@nixpkgs.nixlore.dev>
In-Reply-To: <218783.rc1120295668@nixpkgs.nixlore.dev>
References: <218783@nixpkgs.nixlore.dev> <218783.rc1120295668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218783#discussion_r1120839539
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -757,6 +757,10 @@ Like `stripDebugList`, but only applies to packages’ target platform. By defau
>  
>  Flags passed to the `strip` command applied to the files in the directories listed in `stripDebugList`. Defaults to `-S` (i.e. `--strip-debug`).
>  
> +##### `stripExcludeExtensions` {#var-stdenv-stripExcludeExtensions}
> +
> +A space-separated list of file extensions to avoid stripping. E.g. setting this to `rlib` will exclude all `*.rlib` files from being stripped.

Done. Technically I think `[ "foo" "bar"]` will have the same effect as `[ "foo bar" ]` because of bash, but I'd prefer to document the former since that's the intent (and maybe with structuredattrs the latter will stop working).
