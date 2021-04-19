From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] runLaTeX: added dependency search path argument.
Date: Mon, 19 Apr 2021 18:24:25 +0000
Message-ID: <119883.rc616076918@nixpkgs.nixlore.dev>
In-Reply-To: <119883.rc616061100@nixpkgs.nixlore.dev>
References: <119883@nixpkgs.nixlore.dev> <119883.rc616061100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119883#discussion_r616076918
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/nix/default.nix b/pkgs/tools/typesetting/tex/nix/default.nix
> @@ -63,17 +64,20 @@ rec {
> [...]
>                exts =
>                  if dep.type == "img" then [".pdf" ".png" ".ps" ".jpg"]
>                  else if dep.type == "tex" then [".tex" ""]
>                  else [""];
>                fn = pkgs.lib.findFirst (fn: builtins.pathExists fn) null
> -                (map (ext: dirOf key + ("/" + dep.name + ext)) exts);
> +                (builtins.concatLists
> +                  (map (path: map (ext: toString "${path}/${dep.name}${ext}") exts) searchPath')

> Also "${path}/${file}" is not the same as toString (path + "/${file}"), is that change intentional?

Did not know that. Will revert. Is there a place I can read about what the difference is?

EDIT: I have a hunch it might go like this: string interpolation calls `toString` on the interpolated values, but `+` is straight-up string concatenation, and does not call `toString` (?)

> Why do you have toString here?

Without the extra `toString`s I get errors like `cannot compare a path with a string with context`. I assume this is related to the C++ implementation of `builtins.genericClosure` which compares the new values with old values, and adding the extra `path`s propagates a different string context. (Though, this particular `toString` might not be needed, will try it with only `toString` on line 51)
