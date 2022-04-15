From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hbase: 0.98.24 -> 2.4.11, spark & hadoop: improve interoperability
Date: Fri, 15 Apr 2022 15:53:27 +0000
Message-ID: <166135.rc851345697@nixpkgs.nixlore.dev>
In-Reply-To: <166135.patch.2b0c299990e4@nixpkgs.nixlore.dev>
References: <166135@nixpkgs.nixlore.dev> <166135.patch.2b0c299990e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166135#discussion_r851345697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hbase/default.nix b/pkgs/servers/hbase/default.nix
> @@ -1,22 +1,55 @@
> [...]
> -  };
> +let common = { version, hash, urlSuffix ? "", jdk ? jdk11_headless, tests }:
> +  stdenv.mkDerivation rec {
> +    pname = "hbase";
> +    inherit version;
> +
> +    src = fetchurl {
> +      url = "mirror://apache/hbase/${version}/hbase-${version}${urlSuffix}-bin.tar.gz";

urlSuffix seems to be unused
