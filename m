From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msitools: 0.98 -> 0.99
Date: Mon, 22 Feb 2021 02:07:35 +0000
Message-ID: <113905.c782989438@nixpkgs.nixlore.dev>
In-Reply-To: <113905@nixpkgs.nixlore.dev>
References: <113905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113905#issuecomment-782989438
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PlushBeaver any idea what is up with `msidiff` and `msidump`? Do they miss the executable flag for some reason? They are bash scripts. Maybe upstream could add them.

```
[nix-shell:~/.cache/nixpkgs-review/pr-113905]$ ll results/msitools/bin/
total 608
-r-xr-xr-x 1 root root  26248 Jan  1  1970 msibuild
-r--r--r-- 1 root root   5484 Jan  1  1970 msidiff
-r--r--r-- 1 root root   3293 Jan  1  1970 msidump
-r-xr-xr-x 1 root root  28192 Jan  1  1970 msiextract
-r-xr-xr-x 1 root root  31912 Jan  1  1970 msiinfo
-r-xr-xr-x 1 root root 479176 Jan  1  1970 wixl
-r-xr-xr-x 1 root root  38896 Jan  1  1970 wixl-heat
```

The other binaries seem to generally work.
```
[nix-shell:~/.cache/nixpkgs-review/pr-113905]$ msiinfo
Usage: msiinfo SUBCOMMAND COMMAND-OPTIONS...

Options:
  -h, --help        Show program usage
  -v, --version     Display program version

Available subcommands:
  help              Show program or subcommand usage
  streams           List streams in a .msi file
  tables            List tables in a .msi file
  extract           Extract a binary stream from an .msi file
  export            Export a table in text form from an .msi file
  suminfo           Print summary information
```
