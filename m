From: "osv" <osv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2023-09-15 (python3: 3.10 -> 3.11)
Date: Thu, 15 Feb 2024 16:53:12 +0000
Message-ID: <251878.rc1491329746@nixpkgs.nixlore.dev>
In-Reply-To: <251878.rc1367828186@nixpkgs.nixlore.dev>
References: <251878@nixpkgs.nixlore.dev> <251878.rc1367828186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251878#discussion_r1491329746
X-GitHub-Login: osv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickhouse-cli/default.nix b/pkgs/development/python-modules/clickhouse-cli/default.nix
> @@ -10,11 +10,12 @@
>  
>  buildPythonPackage rec {
>    pname = "clickhouse-cli";
> -  version = "0.3.8";
> +  version = "0.3.9";
> +  format = "pyproject";

I'm using some overlay as workaournd

```nix
{ channels, ... }:

final: prev: {
  clickhouse-cli = channels.unstable.python311Packages.clickhouse-cli.override {
    sqlparse = channels.unstable.python311Packages.sqlparse.overridePythonAttrs (oldAttrs: {
      src = prev.fetchPypi {
        pname = "sqlparse";
        version = "0.4.3";
        hash = "sha256-acqASEa7EU0uw4DkNgqKNA24PwzPOvzusUBN8Cj1cmg=";
      };
      nativeBuildInputs = [
        prev.python311Packages.flit-core
        prev.python311Packages.setuptools
        prev.installShellFiles
      ];
    });
  };
}
```
