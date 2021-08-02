From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: only configure IDE to "no" pre-5.14
Date: Mon, 02 Aug 2021 19:16:53 +0000
Message-ID: <132445.c891269529@nixpkgs.nixlore.dev>
In-Reply-To: <132445@nixpkgs.nixlore.dev>
References: <132445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132445#issuecomment-891269529
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducer:

```
{ buildLinux, fetchFromGitHub, ... }:

let
  version = "5.14-rc4";
in
buildLinux {
  inherit version;

  src = fetchFromGitHub {
    owner = "torvalds";
    repo = "linux";
    rev = "v${version}";
    sha256 = "10vha8nibkgplqrq4prxiycnwav8qpzl50ifak9p42w4bspg2srg";
  };

  modDirVersion = "5.14.0-rc4";

  kernelPatches = [ ];
}
```
