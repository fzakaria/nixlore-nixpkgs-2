From: "dxops" <dxops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP_INI_SCAN_DIR env variable ignored by php binary
Date: Thu, 14 Jan 2021 17:19:44 +0000
Message-ID: <109383.c760339657@nixpkgs.nixlore.dev>
In-Reply-To: <109383@nixpkgs.nixlore.dev>
References: <109383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109383#issuecomment-760339657
X-GitHub-Login: dxops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

` cat /nix/store/1khli85mg6g0mrl66fnpy6wlm90m8qsh-php-with-extensions-7.4.12/bin/php`

```
#! /nix/store/a3fc4zqaiak11jks9zd579mz5v0li8bg-bash-4.4-p23/bin/bash -e
export PHP_INI_SCAN_DIR='/nix/store/1khli85mg6g0mrl66fnpy6wlm90m8qsh-php-with-extensions-7.4.12/lib':$(PHP_INI_SCAN_DIR)
exec -a "$0" "/nix/store/1khli85mg6g0mrl66fnpy6wlm90m8qsh-php-with-extensions-7.4.12/bin/.php-wrapped"  "$@"
```

Env variable concatenation should fix it
