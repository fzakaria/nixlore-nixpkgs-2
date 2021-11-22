From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-c: install my_config.h
Date: Mon, 22 Nov 2021 17:08:58 +0000
Message-ID: <146442.c975739082@nixpkgs.nixlore.dev>
In-Reply-To: <146442@nixpkgs.nixlore.dev>
References: <146442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146442#issuecomment-975739082
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, that fixes the compiler error. I do still have to keep the PATH though, is that within the purview of this package?
> 
> This builds successfully now:
> 
> ```
>       (mach-nix.buildPythonPackage {
>         pname = "mysql-python";
>         version = "1.2.5";
>         requirements = "";
>         src = "https://github.com/farcepest/MySQLdb1/archive/refs/tags/MySQLdb-1.2.5.tar.gz";
>         buildInputs = [ pkgs.mariadb.client pkgs.mariadb-connector-c ];
>         preConfigure = ''
>           sed '/if ( reconnect != -1 ) self->connection\.reconnect = reconnect;/d' ./_mysql.c -i.bkp
>           export PATH="${pkgs.mariadb-connector-c.dev}/bin:$PATH"
>         '';
>       })
> ```

if something from mariadb-connector-c needs to be run during the build then it should be in `nativeBuildInputs` and if libs from it are needed it should be in buildInputs. if both are needed then it should be in both
