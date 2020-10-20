From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-gitignore: filter-out .git
Date: Tue, 20 Oct 2020 19:46:58 +0000
Message-ID: <94960.rc508794614@nixpkgs.nixlore.dev>
In-Reply-To: <94960.rc507978815@nixpkgs.nixlore.dev>
References: <94960@nixpkgs.nixlore.dev> <94960.rc507978815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94960#discussion_r508794614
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

That's a bit strange when there actually is a `.gitignore` present in that directory, though, right?

To me the interpretation '`gitignoreSource` has defaults to work like git and `gitignoreSourcePure` gives you complete control' makes more sense.
