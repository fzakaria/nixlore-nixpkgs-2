From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gauche:_0.9.9_=E2=86=92_0.9.10?=
Date: Sat, 12 Dec 2020 03:11:28 +0000
Message-ID: <106679.rc541486613@nixpkgs.nixlore.dev>
In-Reply-To: <106679.patch.47de48f60047@nixpkgs.nixlore.dev>
References: <106679@nixpkgs.nixlore.dev> <106679.patch.47de48f60047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106679#discussion_r541486613
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gauche/default.nix b/pkgs/development/interpreters/gauche/default.nix
> @@ -1,17 +1,17 @@
> [...]
> +    owner = "shirok";
> +    repo = pname;
> +    rev = "release${lib.replaceChars [ "." ] [ "_" ] version}";
> +    sha256 = "0ki1w7sa10ivmg51sqjskby0gsznb0d3738nz80x589033km5hmb";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig texinfo ];
> +  nativeBuildInputs = [ pkg-config texinfo autoreconfHook ];

Probably this is required:
```
  autoreconfPhase = ''
    ./DIST gen
  '';
```
