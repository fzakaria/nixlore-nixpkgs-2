From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] analog: Fix substitution so it can find its language files
Date: Sat, 02 Oct 2021 17:42:39 +0000
Message-ID: <133540.rc720707526@nixpkgs.nixlore.dev>
In-Reply-To: <133540.rc693331203@nixpkgs.nixlore.dev>
References: <133540@nixpkgs.nixlore.dev> <133540.rc693331203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133540#discussion_r720707526
X-GitHub-Login: Artturin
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

$name/${name} includes the version `something-0.0.1`
$pname/${pname} doesn't `something`

$pname is a shell variable
${pname} is replaced by nix before the phase is run

${} is easier to keep track of visually
