From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] runLaTeX: added dependency search path argument.
Date: Mon, 19 Apr 2021 17:59:18 +0000
Message-ID: <119883.rc616061100@nixpkgs.nixlore.dev>
In-Reply-To: <119883.patch.f442957911c2@nixpkgs.nixlore.dev>
References: <119883@nixpkgs.nixlore.dev> <119883.patch.f442957911c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119883#discussion_r616061100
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

Why do you have `toString` here?

Also `"${path}/${file}"` is not the same as `toString (path + "/${file}")`, is that change intentional?
