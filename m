From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Fri, 17 Mar 2023 06:21:13 +0000
Message-ID: <219942.rc1139815247@nixpkgs.nixlore.dev>
In-Reply-To: <219942.r1345332310@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.r1345332310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1139815247
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/druid/default.nix b/pkgs/applications/networking/cluster/druid/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "apache-druid";
> +  version = "0.22.1";
> +  src = fetchurl {
> +    url = "https://dlcdn.apache.org/druid/${version}/${pname}-${version}-bin.tar.gz";
> +    sha256 = "sha256:0mip2q2qpnws0k7gnw65q82k38wnsfkc8r2xsc252jsv0x9wfwr4";
> +  };
> +  mysql-connector = fetchurl {

can this be replaced with
```
${pkgs.mysql_jdbc}/share/java/mysql-connector-j.jar
```
?
