From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Coq: adapt for upcoming 8.14
Date: Tue, 29 Jun 2021 11:38:22 +0000
Message-ID: <128603.rc660531831@nixpkgs.nixlore.dev>
In-Reply-To: <128603.rc660433390@nixpkgs.nixlore.dev>
References: <128603@nixpkgs.nixlore.dev> <128603.rc660433390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128603#discussion_r660531831
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -129,14 +129,14 @@ self = stdenv.mkDerivation {
> [...]
>  
>    postPatch = ''
>      UNAME=$(type -tp uname)
>      RM=$(type -tp rm)
> -    substituteInPlace configure --replace "/bin/uname" "$UNAME"
>      substituteInPlace tools/beautify-archive --replace "/bin/rm" "$RM"
> -    substituteInPlace configure.ml --replace '"md5 -q"' '"md5sum"'
> +    substituteInPlace ${if versionAtLeast "8.14" then "tools/configure/" else ""}configure.ml --replace '"md5 -q"' '"md5sum"'

Good point, this was removed in 8.7.
