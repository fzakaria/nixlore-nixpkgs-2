From: "csabahenk" <csabahenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby: documentation is missing
Date: Mon, 10 Jan 2022 13:18:49 +0000
Message-ID: <154283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154283
X-GitHub-Login: csabahenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The _*.ri_ documentation is not generated (or shipped) with the build, so _ri(1)_, the standard doc cli for Ruby, is not displaying the documentation for core / stdlib APIs. (Nb. Ruby has a _docSupport_ opion, which is `true` by default.) This is true for all versions shipped by nixpkgs.

## Steps to reproduce

Actual:
```
$ ri Hash
Nothing known about Hash
```
Expected:
```
$ ri Hash
= Hash < Object                                                                                                                                                                                                                                                                                                               
 
------------------------------------------------------------------------
= Includes:
Enumerable (from ruby core)

(from ruby core)                                                                                                                                                                                                                                                                                                              
------------------------------------------------------------------------
A Hash maps each of its unique keys to a specific value.
...
```
## Technical details
```
$ nix-shell -p nix-info --run "nix-info -m"
 - host os: `Linux 5.10.89, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335037.e67c94a1adb"`
 - channels(csaba): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
The posix path for the Ruby _*.ri_ files is _/usr/share/ri/\<ruby version\>/system_ (eg. documentation of the `Hash` class, that was looked for in the above example, should reside at _/usr/share/ri/\<ruby version\>/system/Hash/cdesc-Hash.ri_). _/usr/share/ri_ does not exist in the Nix  ruby packages.

I checked for the effect of the _docSupport_ option; only difference I see is that if it's enabled, the _/usr/share/ruby/doc_ directory is created, otherwise it's not (and it's left empty even in the former case). I don't know of any reliance of the Ruby ecosystem on _/usr/share/ruby/doc_ (all I know is that some distros chose to place some package miscellany in it, like _LICENSE_). Documentation in Ruby world means _*.ri_.

I tried to locate _*.ri_  files via nix-index / nix-locate (maybe they are slated to some other package?), but even that does not give anything either.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154283
