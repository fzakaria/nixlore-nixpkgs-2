From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbear: expose optional scp support
Date: Sat, 13 Nov 2021 03:08:05 +0000
Message-ID: <136006.rc748673492@nixpkgs.nixlore.dev>
In-Reply-To: <136006.patch.cb49b9265913@nixpkgs.nixlore.dev>
References: <136006@nixpkgs.nixlore.dev> <136006.patch.cb49b9265913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136006#discussion_r748673492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dropbear/default.nix b/pkgs/tools/networking/dropbear/default.nix
> @@ -12,24 +27,33 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
>  
>    # https://www.gnu.org/software/make/manual/html_node/Libraries_002fSearch.html
>    preConfigure = ''
> -    makeFlags=VPATH=`cat $NIX_CC/nix-support/orig-libc`/lib
> +    makeFlagsArray=(
> +      VPATH=`cat $NIX_CC/nix-support/orig-libc`/lib
> +      PROGRAMS="${lib.concatStringsSep " " [ "dropbear" "dbclient" "dropbearkey" "dropbearconvert" ] ++ lib.optionals enableSCP ["scp"]}"

```suggestion
      PROGRAMS="${lib.concatStringsSep " " ([ "dropbear" "dbclient" "dropbearkey" "dropbearconvert" ] ++ lib.optionals enableSCP ["scp"])}"
```

I think we are missing those.
