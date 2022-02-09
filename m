From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl - add wrapper with output derivation overridable
Date: Wed, 09 Feb 2022 02:10:25 +0000
Message-ID: <158018.c1033263278@nixpkgs.nixlore.dev>
In-Reply-To: <158018@nixpkgs.nixlore.dev>
References: <158018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158018#issuecomment-1033263278
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the new version, having to write

```nix
{
  tk869 = (pkgs.tk-8_6.override {
    fetchurl = fetchurlOverridableOutput;
    tcl = tcl869; # Something overriding `tcl-8_6 to an older version
  }).overrideAttrs (self: rec {
    src = self.src.override { sha256 = "1d7bfkxpacy33w5nahf73lkwxqpff44w1jplg7i2gmwgiaawvjwg"; };
  });
}
```

is somewhat awkward, and it doesn't really look any better than

```nix
{
  tk869 = (pkgs.tk-8_6.override {
    fetchurl = args: lib.makeOverridable fetchurl args;
    tcl = tcl869; # Something overriding `tcl-8_6 to an older version
  }).overrideAttrs (self: rec {
    src = self.src.override { sha256 = "1d7bfkxpacy33w5nahf73lkwxqpff44w1jplg7i2gmwgiaawvjwg"; };
  });
}
```

And in particular, this new approach doesn't scale once you start looking at other fetchers, unless we want to have a separate copy of every single fetcher that is named e.g. `fetchFromGitHubOverridableOutput`.

If we can't just make the fetcher overridable by default, then I would rather see us simply document this override trick in the manual. It could also be documented in comments in `pkgs/build-support/fetchurl/default.nix` so anyone who writes `nix edit nixpkgs#fetchurl` can stumble across it.
