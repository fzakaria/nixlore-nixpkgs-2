From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Fri, 26 Nov 2021 01:40:39 +0000
Message-ID: <141883.rc757181853@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc756807921@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc756807921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r757181853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -389,24 +398,22 @@ qtbaseDrv = stdenv.mkDerivation rec {
>      ''-${if libmysqlclient != null then "plugin" else "no"}-sql-mysql''
>      ''-${if postgresql != null then "plugin" else "no"}-sql-psql''
>  
> -    "-make libs"
> -    "-make tools"
> +    "-make" "libs"
> +    "-make" "tools"

> how would i pass -o "a b" to configure? configureFlags = [ ''-o "a b"'' ]...?

I think that would need to be escaped but I am not fully sure:

```nix
configureFlags = [ "-o \"a b\"" ]
```
