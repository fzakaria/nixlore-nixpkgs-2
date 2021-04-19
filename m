From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] runLaTeX: added dependency search path argument.
Date: Mon, 19 Apr 2021 18:51:53 +0000
Message-ID: <119883.rc616094126@nixpkgs.nixlore.dev>
In-Reply-To: <119883.rc616061100@nixpkgs.nixlore.dev>
References: <119883@nixpkgs.nixlore.dev> <119883.rc616061100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119883#discussion_r616094126
X-GitHub-Login: veprbl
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

> Is there a place I can read about what the difference is?

Sorry, didn't mean to be cryptic. The "${path}/${file}" will first put the whole "path" directory into the nix store and the resulting string will point to a file in that store directory. The `path + "/${file}"` doesn't try to reduce "path" itself to a string, the result will be still a path (in nixlang terms), so that allows for just a file to be placed into the store.
