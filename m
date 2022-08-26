From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: 2.7.4 -> 2.8.0 WIP
Date: Fri, 26 Aug 2022 23:56:08 +0000
Message-ID: <170930.c1229047991@nixpkgs.nixlore.dev>
In-Reply-To: <170930@nixpkgs.nixlore.dev>
References: <170930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170930#issuecomment-1229047991
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cyounkins, okay I did a bit of hacking and I can confirm that fbf3924f64f does fix #91730.  Problem is, I had to do a bunch of silly things to get it to build:

* checkout nut, ./autogen.sh locally, point src to the local copy (not sure why but I can't get this step working in a hook)
* add perl and python as deps
* add config options "--without-cgi --without-pynut --with-snmp=no"
* `NIX_CFLAGS_COMPILE = [ "-std=c++14" ];`

With all that done it does use LD_LIBRARY_PATH properly.

```
[nix-shell:~]$ nut-scanner -a
OLDNUT
USB
XML
AVAHI
IPMI
EATON_SERIAL
```
