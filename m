From: "betawaffle" <betawaffle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule: vendoring doesn't copy C sources
Date: Thu, 28 May 2020 21:26:08 +0000
Message-ID: <89128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89128
X-GitHub-Login: betawaffle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Some modules-based packages build fine when using `modSha256`, but break when using `vendorSha256` because `go mod vendor` does not copy C files from the source.

**To Reproduce**
Attempt to build this package:

```nix
{ buildGoModule, fetchFromGitHub, lib }:

buildGoModule rec {
  pname   = "sqlc";
  version = "1.3.0";

  src = fetchFromGitHub {
    owner  = "kyleconroy";
    repo   = pname;
    rev    = "v${version}";
    sha256 = "1cj73zjbb1clc8c0dk8gzhzfycch5c6qfgzixc19kcpcq16sifyl";
  };

  vendorSha256 = "0y4n6w3dhplmkcd5lym7cngfn0h017sdzs2rw5bcabfyiyzm6dfa";

  subPackages = [ "cmd/${pname}" ];

  meta = with lib; {
    description = "Generate type-safe Go from SQL";
    homepage    = https://sqlc.dev;
    license     = licenses.mit;
    platforms   = platforms.linux ++ platforms.darwin;
  };
```

**Expected behavior**
It should build the `sqlc` binary with no errors.

**Notify maintainers**
@kalbasit

**Metadata**
I personally ran into this problem using nixpkgs @ 571212eb839d482992adb05479b86eeb6a9c7b2f, but it should be the same on master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89128
