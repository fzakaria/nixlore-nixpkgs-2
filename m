From: "guillemcanal" <guillemcanal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set PHP_INI_SCAN_DIR only when not provided
Date: Wed, 02 Feb 2022 07:55:17 +0000
Message-ID: <157287.c1027671669@nixpkgs.nixlore.dev>
In-Reply-To: <157287@nixpkgs.nixlore.dev>
References: <157287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157287#issuecomment-1027671669
X-GitHub-Login: guillemcanal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aanderse to my knowledge the `--prefix` option is cumulative, `--set-default` with only set `PHP_INI_SCAN_DIR` when not explicitly provided in the same shell.

`--prefix` produce :

```bash
export PHP_INI_SCAN_DIR='/nix/store/azm8w4an006vmrv58m5zswpcnqrhpwcz-php-with-extensions-8.1.2/lib'${PHP_INI_SCAN_DIR:+':'}$PHP_INI_SCAN_DIR
```


`--set-default` :

```bash
export PHP_INI_SCAN_DIR=${PHP_INI_SCAN_DIR-'/nix/store/mxsd4c98bnngx9cgjkv8s0wsiibxkjzk-php-with-extensions-8.1.2/lib'}
````
