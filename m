From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Wed, 22 Jun 2022 11:12:23 +0000
Message-ID: <168413.c1162966092@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1162966092
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims `epson-escpr2` was broken by 97c43828fb7e016b4ee8fe434bc4d5e0b8a8b4be `fixLibtool(): patch ./configure, add file to common-path.nix`:

```
$ nix build -f. -L epson-escpr2
...
epson-inkjet-printer-escpr2> patching sources
epson-inkjet-printer-escpr2> applying patch /nix/store/ljqnzvnhv6v0c4pvwry3617fp8j7q3bv-cups-filter-ppd-dirs.patch
epson-inkjet-printer-escpr2> patching file configure
epson-inkjet-printer-escpr2> configuring
epson-inkjet-printer-escpr2> fixing libtool script ./ltmain.sh
epson-inkjet-printer-escpr2> mktemp: (null): Invalid argument
```
