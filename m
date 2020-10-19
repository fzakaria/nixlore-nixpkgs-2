From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-gitignore: filter-out .git
Date: Mon, 19 Oct 2020 18:36:52 +0000
Message-ID: <94960.rc507978815@nixpkgs.nixlore.dev>
In-Reply-To: <94960.patch.a5a383a389bf@nixpkgs.nixlore.dev>
References: <94960@nixpkgs.nixlore.dev> <94960.patch.a5a383a389bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94960#discussion_r507978815
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nix-gitignore/default.nix b/pkgs/build-support/nix-gitignore/default.nix
> @@ -98,7 +98,7 @@ in rec {
>      let
>        onPath = f: a: if typeOf a == "path" then f a else a;
>        str_patterns = map (onPath readFile) (lib.toList file_str_patterns);
> -    in concatStringsSep "\n" str_patterns;
> +    in ".git\n" + (concatStringsSep "\n" str_patterns);

I think it indeed makes some sense to add `.git` to the default filters for `gitignoreSource`.

This doesn't seem to be the right place to put this default value to me, though:

The 2 documented entry points for nix-gitignore are `gitignoreSource` and `gitignoreSourcePure`. They both call `gitignoreFilterSourcePure`, but `gitignoreSource` adds `.gitignore` to the parameters (via `withGitignoreFile`), while `gitignoreSourcePure` does not.

To be consistent I think it the additional default `.git` ignore should only be added to `gitignoreSource`, and `gitignoreSourcePure` should remain 'pure'. So I think `.git` should be added to `withGitignoreFile` (perhaps renamed to `withDefaults` or something?) instead of `gitignoreCompileIgnore`
