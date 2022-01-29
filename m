From: "guillemcanal" <guillemcanal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP environments try to load extensions more than once
Date: Sat, 29 Jan 2022 14:08:00 +0000
Message-ID: <127820.c1024918845@nixpkgs.nixlore.dev>
In-Reply-To: <127820@nixpkgs.nixlore.dev>
References: <127820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127820#issuecomment-1024918845
X-GitHub-Login: guillemcanal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A good fix for this issue, would be to check if `PHP_INI_SCAN_DIR` was already provided.

Here's an example  for `/nix/store/zn50wlrf73ff12w88ynvha3y0bp7ydpm-php-with-extensions-8.1.1/bin/php`
  
```bash
#! /nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash -e
export PHP_INI_SCAN_DIR="${PHP_INI_SCAN_DIR:-"/nix/store/zn50wlrf73ff12w88ynvha3y0bp7ydpm-php-with-extensions-8.1.1/lib"}"
"/nix/store/zn50wlrf73ff12w88ynvha3y0bp7ydpm-php-with-extensions-8.1.1/bin/.php-wrapped" "$@"
```
