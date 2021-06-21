From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php/generic: Allow to extend PHP_INI_SCAN_DIR
Date: Mon, 21 Jun 2021 13:19:10 +0000
Message-ID: <125405.c865027029@nixpkgs.nixlore.dev>
In-Reply-To: <125405@nixpkgs.nixlore.dev>
References: <125405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125405#issuecomment-865027029
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hacky deduplicated method:
```bash
case "${PHP_INI_SCAN_DIR:-}" in
  *'/nix/store/0rnd8xcd89fma3jnldaagqhhgfm8ny0d-php-with-extensions-7.4.20/lib'*)
    ;;
  *)
    export PHP_INI_SCAN_DIR='/nix/store/0rnd8xcd89fma3jnldaagqhhgfm8ny0d-php-with-extensions-7.4.20/lib'${PHP_INI_SCAN_DIR:+':'}$PHP_INI_SCAN_DIR
    ;;
esac
```

Let me see if I can get `makeWrapper` to do that…
