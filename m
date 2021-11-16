From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat-mysql-jdbc: remove build.sh
Date: Tue, 16 Nov 2021 15:34:36 +0000
Message-ID: <146254.rc750396898@nixpkgs.nixlore.dev>
In-Reply-To: <146254.patch.04a4175ff7e6@nixpkgs.nixlore.dev>
References: <146254@nixpkgs.nixlore.dev> <146254.patch.04a4175ff7e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146254#discussion_r750396898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/tomcat/jdbc/mysql/default.nix b/pkgs/servers/http/tomcat/jdbc/mysql/default.nix
> @@ -2,12 +2,19 @@
>  
>  stdenv.mkDerivation {
>    pname = "tomcat-mysql-jdbc";
> -  builder = ./builder.sh;
> -  buildInputs = [ mysql_jdbc ];
> -
> -  inherit mysql_jdbc;
>    version = mysql_jdbc.version;

```suggestion
  inherit (mysql_jdbc) version;
```
