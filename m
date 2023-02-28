From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: add stripExclude
Date: Tue, 28 Feb 2023 15:52:02 +0000
Message-ID: <218783.rc1120295668@nixpkgs.nixlore.dev>
In-Reply-To: <218783.patch.0bffcc3f3cef@nixpkgs.nixlore.dev>
References: <218783@nixpkgs.nixlore.dev> <218783.patch.0bffcc3f3cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218783#discussion_r1120295668
X-GitHub-Login: fricklerhandwerk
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

```suggestion
A space-separated list of file extensions to avoid stripping.

This example excludes all `*.rlib` files from being stripped:

```nix
stdenv.mkDerivation {
  # ...
  stripExcludeExtension = [ "rlib" ]
  # ...
}
```

Not sure if the example is meaningful, but in any case please provide a complete example without placeholders. The fact that I'm not sure whether mine is right hints at that important information is missing.
