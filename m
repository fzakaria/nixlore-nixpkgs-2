From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Thu, 18 Aug 2022 23:54:10 +0000
Message-ID: <181171.rc949689007@nixpkgs.nixlore.dev>
In-Reply-To: <181171@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#discussion_r949689007
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fff/default.nix b/pkgs/applications/misc/fff/default.nix
> @@ -11,16 +11,16 @@ stdenv.mkDerivation rec {
> [...]
>    dontBuild = true;
>  
>    makeFlags = [ "PREFIX=$(out)" ];
>  
>    postInstall = ''
> -    wrapProgram "$out/bin/fff" --prefix PATH : $pathAdd
> +    wrapProgram "$out/bin/fff" \
> +      --prefix PATH : ${lib.makeBinPath [ coreutils file w3m xdotool ]}

This is missing a trailing `\` - it fails to build.
