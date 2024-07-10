From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Wed, 10 Jul 2024 17:49:08 +0000
Message-ID: <219942.rc1672724929@nixpkgs.nixlore.dev>
In-Reply-To: <219942.patch.99438044e72b@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.patch.99438044e72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1672724929
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/druid/package.nix b/pkgs/by-name/dr/druid/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  version = "29.0.0";
> +  src = fetchurl {
> +    url = "mirror://apache/druid/${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}-bin.tar.gz";
> +    sha256 = "sha256-Ka/coMWYXDjP18hgwwJq+xzSO7tL7/XtIZRcekpX6g4=";
> +  };
> +  mysqlConnector = fetchurl {
> +    url = "https://repo1.maven.org/maven2/mysql/mysql-connector-java/5.1.48/mysql-connector-java-5.1.48.jar";
> +    hash = "sha256:1a7cnr4r03mv7j0d6sji07m892ygcr7wgya4mzj5l7w2lfm6rqjn";

please use SRI hash:

```
$ nix hash to-sri --type sha256 'sha256:1a7cnr4r03mv7j0d6sji07m892ygcr7wgya4mzj5l7w2lfm6rqjn'
sha256-VuJsqqOCH1rkr0T5x09mz4uE6gFRatOAPLsOkEm27Kg=
```

```suggestion
    hash = "sha256-VuJsqqOCH1rkr0T5x09mz4uE6gFRatOAPLsOkEm27Kg=";
```
