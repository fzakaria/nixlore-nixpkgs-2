From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: fixes attributes being ignored
Date: Wed, 26 Apr 2023 15:51:23 +0000
Message-ID: <228023.c1523653845@nixpkgs.nixlore.dev>
In-Reply-To: <228023@nixpkgs.nixlore.dev>
References: <228023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228023#issuecomment-1523653845
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any of your derivation you want to share to test this againt ?

Perhaps anything that uses `rockspecFilename` rather than `knownRockspec` would make a fine test, since nothing in nixpkgs currently seems to use/test it (alternatively, deprecate that argument and require `knownRockspec`?)

A random example of a tool I use, but may be too simple of a test:

```nix
{ lua, fetchFromGitHub }: lua.pkgs.buildLuarocksPackage rec {
  pname = "lua-amalg";
  version = "0.8";
  src = fetchFromGitHub {
    owner = "siffiejoe";
    repo = pname;
    rev = "v${version}";
    sha256 = "1a569hrras5wm4gw5hr2i5hz899bwihz1hb31gfnd9z4dsi8wymb";
  };
  rockspecVersion = "scm-0";
  rockspecFilename = "amalg-${rockspecVersion}.rockspec";
}
```
