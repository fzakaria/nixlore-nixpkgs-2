From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGraalvmNativeImage: allow overriding attributes
Date: Sat, 18 Feb 2023 11:39:19 +0000
Message-ID: <216855.c1435649485@nixpkgs.nixlore.dev>
In-Reply-To: <216855@nixpkgs.nixlore.dev>
References: <216855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216855#issuecomment-1435649485
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is that an issue in any way, shape, or form? OBVIOUSLY you need to also override the SHA for the `src` and changing just `version` won't work. That is in no way an problem with `overrideAttrs`, it is a completely expected behavior.

This is a common newbie trap: it seems easy to just update your version, especially because most derivations does something like this:

```nix
{ stdenv, ... }:

stdenv.mkDerivation rec {
  pname = "foo";
  version = "123";

  src = fetchurl {
    url = "https://foo.com/downloads/v${version}.tar.gz";
    sha256 = "somehash";
  };
}
```

You would expect that at least it would give you a hash conflict or something, but if you `overrideAttrs` the derivation above it will happily build but using the previous version because the `src.url` still points to the previous version. The reason is that the attrset was already evaluated before, because `rec` evals only once when the attrset is defined.

A similar issue is happening here, the attrset was already evaluated when the derivation was defined and `jar = args.src` was the calculated value, and it needs redefined during the `overrideAttrs`.
