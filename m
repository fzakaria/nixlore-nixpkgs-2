From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passExtensions.pass-import: install extension script and completion
Date: Fri, 16 Apr 2021 12:59:54 +0000
Message-ID: <119571.r637670289@nixpkgs.nixlore.dev>
In-Reply-To: <119571@nixpkgs.nixlore.dev>
References: <119571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119571#pullrequestreview-637670289
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds & runs via ``nix-review``

```
1 package built:
passExtensions.pass-import
[nix-shell:~/.cache/nixpkgs-review/pr-119571]$ cat shell.nix
{ pkgs ? import ./nixpkgs {} }:
with pkgs;
stdenv.mkDerivation {
  name = "env";
  buildInputs = [
    (pass.withExtensions(ext: with ext; [ pass-import ]))
  ];
  unpackPhase = ":";
  installPhase = "touch $out";
}

[nix-shell:~/.cache/nixpkgs-review/pr-119571]$ pass import --help
usage: pass import [-r path] [-p path] [-k KEY] [-a] [-f] [-c] [-C] [--sep CHAR] [--del CHAR] [--cols COLS]
                   [--config CONFIG] [-l] [-h] [-V] [-v | -q]
                   [src [src ...]]

  Import data from most of the password manager. Passwords are imported into
  the existing default password store; therefore, the password store must have
  been initialised before with 'pass init'.

Password managers:
  src                   Path to the data to import. Can also be the password manager name followed by the path to the
                        data to import. The password manager name can be: 1password, aegis, andotp, apple-keychain,
                        bitwarden, blur, buttercup, chrome, clipperz, csv, dashlane, encryptr, enpass, firefox, fpm,
                        freeotp+, gnome, gnome-auth, gorilla, kedpm, keepass, keepassx, keepassx2, keepassxc, keeper,
                        lastpass, myki, network-manager, padlock, pass, passman, passpack, passpie, pwsafe,
                        revelation, roboform, saferpass, upm, zoho

Common optional arguments:
  -r path, --root path  Only import the password from a specific subfolder.
  -p path, --path path  Import the passwords to a specific subfolder.
  -k KEY, --key KEY     Path to a keyfile if required by a manager.
  -a, --all             Also import all the extra data present.
  -f, --force           Overwrite existing passwords.
  -c, --clean           Make the paths more command line friendly.
  -C, --convert         Convert invalid characters present in the paths.

Extra optional arguments:
  --sep CHAR            Provide a characters of replacement for the path separator. Default: '-'
  --del CHAR            Provide an alternative CSV delimiter character. Default: ','
  --cols COLS           CSV expected columns to map columns to credential attributes. Only used by the csv importer.
  --config CONFIG       Set a config file. Default: '.import'

Help related optional arguments:
  -l, --list            List the supported password managers.
  -h, --help            Show this help message and exit.
  -V, --version         Show the program version and exit.
  -v, --verbose         Set verbosity level, can be used more than once.
  -q, --quiet           Be quiet.

More information may be found in the pass-import(1) man page.
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
