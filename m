From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 27 Jan 2021 18:43:01 +0000
Message-ID: <100655.c768492288@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-768492288
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I understand, nix glibc doesn't read typical `/etc/ld.so.cache`

This is correct. https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/libraries/glibc/dont-use-system-ld-so-cache.patch



> In the FHS bwrap environment where the first stage runs, you'd want to configure your bwrap to point it to a ld.so.cache that describes the FHS environment's libraries (your graphics drivers' dependencies).

This is very do-able

```
$ echo /nix/store/2wwb85hrvvfzkhrlwcj3pqi60nlbi9cq-python3-3.8.7/lib > ld.so.conf
$ ldconfig -f ld.so.conf -C tmp.cache
$ cat tmp.cache | grep python3
grep: (standard input): binary file matches
```
in practice we can just do
```
let
  nixPkgsLdConf = writeFile "ld.so.conf" "${lib.concateStringsSep "\n" runtimeLibraries}";
in
...
  ldconfig -f ${nixPkgsLdConf} -C /etc/ld.so.cache
```
the ldconfig call would just be done here in the wrapper script https://github.com/NixOS/nixpkgs/blob/0b5fd3b7847445f3683ff60c8b896a7f2adc3b0e/pkgs/games/steam/fhsenv.nix#L256 which gets ran inside of nixpkgs's bwrap. So even `/run/open-driver/lib` could be captured on NixOS, and `/usr/local/lib` could be captured on non-NixOS systems.
