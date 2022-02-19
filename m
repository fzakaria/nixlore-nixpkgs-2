From: "gerardbosch" <gerardbosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix profile install nixpkgs#perl => perl: warning: Setting locale failed.
Date: Sat, 19 Feb 2022 16:22:32 +0000
Message-ID: <160915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160915
X-GitHub-Login: gerardbosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I install Perl with Nix with the following command:
```console
nix profile install nixpkgs#perl
```
Then, when I run `perl` there's always a warning (see below).

If I run the perl binary that comes with my distro (Ubuntu) or I install perl with Linux Homebrew, it works with no issues.

### Steps To Reproduce
Steps to reproduce the behavior:

Run perl, e.g.:
```console
❯ perl -e exit
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
	LANGUAGE = (unset),
	LC_ALL = (unset),
	LC_TELEPHONE = "es_ES.UTF-8",
	LC_MEASUREMENT = "es_ES.UTF-8",
	LC_NAME = "es_ES.UTF-8",
	LC_PAPER = "es_ES.UTF-8",
	LC_ADDRESS = "es_ES.UTF-8",
	LC_IDENTIFICATION = "es_ES.UTF-8",
	LC_NUMERIC = "es_ES.UTF-8",
	LC_TIME = "es_ES.UTF-8",
	LC_MONETARY = "es_ES.UTF-8",
	LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
```
### Expected behavior
Perl runs with no errors or warnings.

### Notify maintainers

### Additional context

Installed Perl version:
```console
❯ nix profile list | grep 'perl'             
28 flake:nixpkgs#legacyPackages.x86_64-linux.perl github:NixOS/nixpkgs/b66b39216b1fef2d8c33cc7a5c72d8da80b79970#legacyPackages.x86_64-linux.perl /nix/store/4i0gfyhwf63ycz5j489mgkh2nlinnvfi-perl-5.34.0
```
Output of `locale`:
```console
❯ locale
LANG=en_US.UTF-8
LANGUAGE=
LC_CTYPE="en_US.UTF-8"
LC_NUMERIC=es_ES.UTF-8
LC_TIME=es_ES.UTF-8
LC_COLLATE="en_US.UTF-8"
LC_MONETARY=es_ES.UTF-8
LC_MESSAGES="en_US.UTF-8"
LC_PAPER=es_ES.UTF-8
LC_NAME=es_ES.UTF-8
LC_ADDRESS=es_ES.UTF-8
LC_TELEPHONE=es_ES.UTF-8
LC_MEASUREMENT=es_ES.UTF-8
LC_IDENTIFICATION=es_ES.UTF-8
LC_ALL=
```
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.0-28-generic, Ubuntu, 21.10 (Impish Indri)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(gerard): `"nixgl, nixpkgs-22.05pre337745.e7caea7700d"`
 - nixpkgs: `/home/gerard/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160915
