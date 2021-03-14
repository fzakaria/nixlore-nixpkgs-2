From: "kubek2k" <kubek2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pango:_1.47.0_=E2=86=92_1.48.3?=
Date: Sun, 14 Mar 2021 20:57:52 +0000
Message-ID: <116347.rc593959910@nixpkgs.nixlore.dev>
In-Reply-To: <116347.rc593956646@nixpkgs.nixlore.dev>
References: <116347@nixpkgs.nixlore.dev> <116347.rc593956646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116347#discussion_r593959910
X-GitHub-Login: kubek2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
> @@ -1,57 +1,88 @@
> [...]
> +  ] ++ lib.optionals x11Support [
> +    libXft
> +  ];
>  
>    mesonFlags = [
> -    "-Dgtk_doc=${if stdenv.isDarwin then "false" else "true"}"
> +    "-Dgtk_doc=true"
>    ] ++ lib.optionals stdenv.isDarwin [

with above change everthing works fine (need to override cairo and harfbuzz, to get rid of X libs)
