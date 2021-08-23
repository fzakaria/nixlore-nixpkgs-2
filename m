From: "p-h" <p-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] analog: Fix substitution so it can find its language files
Date: Mon, 23 Aug 2021 15:51:29 +0000
Message-ID: <133540.rc694097325@nixpkgs.nixlore.dev>
In-Reply-To: <133540.rc693331203@nixpkgs.nixlore.dev>
References: <133540@nixpkgs.nixlore.dev> <133540.rc693331203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133540#discussion_r694097325
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/analog/default.nix b/pkgs/tools/admin/analog/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      sed -i src/anlghead.h \
>        -e "s|#define DEFAULTCONFIGFILE .*|#define DEFAULTCONFIGFILE \"$out/etc/analog.cfg\"|g" \
> -      -e "s|#define LANGDIR .*|#define LANGDIR \"$out/share/$pname}/lang/\"|g"
> +      -e "s|#define LANGDIR .*|#define LANGDIR \"$out/share/$pname/lang/\"|g"

4b917336f4858963e718e120bb555859e9d7c70b removed exactly what you are suggesting. Is there a reason to prefer one over the other?
