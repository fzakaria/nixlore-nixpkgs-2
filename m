From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Tue, 28 Jun 2022 04:28:48 +0000
Message-ID: <179406.c1168206384@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#issuecomment-1168206384
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar You "recently" touched mysql-workbench. Do you have a suggestion how to fix it?
```
$ nix-build -A mysql-workbench
error: attribute 'dev' missing

       at pkgs/development/libraries/gdal/default.nix:89:28:

           88|     "-DGEOTIFF_LIBRARY_RELEASE=${libgeotiff}/lib/libgeotiff${stdenv.hostPlatform.extensions.sharedLibrary}"
           89|     "-DMYSQL_INCLUDE_DIR=${libmysqlclient.dev}/include/mysql"
             |                            ^
           90|     "-DMYSQL_LIBRARY=${libmysqlclient}/lib/mysql/libmysqlclient${stdenv.hostPlatform.extensions.sharedLibrary}"
```
The relevant code is in `pkgs/top-level/all-packages.nix`:
```
mysql-workbench = callPackage ../applications/misc/mysql-workbench (let mysql = mysql57; in {
  gdal = gdal.override {
    libmysqlclient = mysql // {
      lib = { dev = mysql; }
    ;}
  ;};
  mysql = mysql;
  pcre = pcre-cpp;
  jre = jre8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
});
```
