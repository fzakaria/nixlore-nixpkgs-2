From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting locale to "eo" causes NixOS to fail to build, citing "unknown keysym 'left_double_quotation_mark'"
Date: Sat, 30 Jul 2022 04:31:14 +0000
Message-ID: <179607.c1200087245@nixpkgs.nixlore.dev>
In-Reply-To: <179607@nixpkgs.nixlore.dev>
References: <179607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179607#issuecomment-1200087245
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gravndal I guess we can patch it like this?

```nix
  glibcSupportedLocales = pkgs.runCommand "glibc-supported-locales" { } ''
    unpackFile ${pkgs.glibc.src}
    cat glibc-2*/localedata/SUPPORTED | grep ' \\' | sort -u > $out
  '';

  isUnicode = elem "${toUpper config.i18n.defaultLocale}/UTF-8" (
    splitString " \\\n" (toUpper (readFile "${glibcSupportedLocales}"))
  );
```
