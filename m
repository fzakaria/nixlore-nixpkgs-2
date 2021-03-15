From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dateparser: run tests
Date: Mon, 15 Mar 2021 16:52:15 +0000
Message-ID: <115843.c799576280@nixpkgs.nixlore.dev>
In-Reply-To: <115843@nixpkgs.nixlore.dev>
References: <115843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115843#issuecomment-799576280
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`TZPATH` is set in `lib/python3.9/_sysconfigdata__linux_x86_64-linux-gnu.py `.
```
$ nix-shell -p python39 -I nixpkgs=. --pure --run "python3 -c 'import zoneinfo; zoneinfo.ZoneInfo(key=\"US/Eastern\")'"
```
functions as well.
Same as
```
$ nix-shell -p python39.pkgs.setuptools -I nixpkgs=. --pure --run "python3 -c 'import zoneinfo; zoneinfo.ZoneInfo(key=\"US/Eastern\")'"
```
showing `buildPythonPackage` is not causing trouble either.

```
with import ./. {};

runCommand "tztest" {} ''
  ${python39.interpreter} -c "import zoneinfo; zoneinfo.ZoneInfo(key=\"US/Eastern\")"
  touch $out
''
```
succeed as wel for me.

Maybe the tests override `TZPATH`?
