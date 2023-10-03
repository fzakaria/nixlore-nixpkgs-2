From: "tmillr" <tmillr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.middleclass: init at 4.1.1-0
Date: Tue, 03 Oct 2023 10:45:32 +0000
Message-ID: <258547.c1744708800@nixpkgs.nixlore.dev>
In-Reply-To: <258547@nixpkgs.nixlore.dev>
References: <258547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258547#issuecomment-1744708800
X-GitHub-Login: tmillr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can generate the nix code by running luarocks-nix https://github.com/nix-community/luarocks-nix `luarocks nix middleclass`. It seems to fail though.

I can actually get it to generate with that cmd (via `nix shell nixpkgs#luarocks-nix -c luarocks nix middleclass`):

```nix
{ luaOlder, buildLuarocksPackage, fetchurl, lua }:
buildLuarocksPackage {
  pname = "middleclass";
  version = "4.1.1-0";
  knownRockspec = (fetchurl {
    url    = "mirror://luarocks/middleclass-4.1.1-0.rockspec";
    sha256 = "10xzs48lr1dy7cx99581r956gl16px0a9gbdlfar41n19r96mhb1";
  }).outPath;
  src = fetchurl {
    url    = "https://github.com/kikito/middleclass/archive/v4.1.1.tar.gz";
    sha256 = "11ahv0b9wgqfnabv57rb7ilsvn2vcvxb1czq6faqrsqylvr5l7nh";
  };

  disabled = (luaOlder "5.1");
  propagatedBuildInputs = [ lua ];

  meta = {
    homepage = "https://github.com/kikito/middleclass";
    description = "A simple OOP library for Lua";
    license.fullName = "MIT";
  };
}
```

Maybe it's working for me because my local nix installation is on unstable (instead of master)?

Although it seems to have a slightly different structure compared to what the mass-updater outputs? For example, here's the previous commit affecting the Lua pkg list/csv: https://github.com/NixOS/nixpkgs/commit/895d66d915f66d75a610294515b3c7da506c0444

---

> if you dont mind I can do it in your stead this week ?

That's totally fine by me, whatever works.

I'll include what I've got for now. It appears to build just fine and can be `required` in the lua repl.

This lua module consists of just a single file named `middleclass.lua` which is located in the root of the repo. Hopefully this doesn't cause issues when used with neovim?
