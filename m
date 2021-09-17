From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.beautifulsoup4 fails to build on Darwin
Date: Fri, 17 Sep 2021 18:46:40 +0000
Message-ID: <137678.c922007427@nixpkgs.nixlore.dev>
In-Reply-To: <137678@nixpkgs.nixlore.dev>
References: <137678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137678#issuecomment-922007427
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jupblb You can try removing `lxml` from the `beautifulsoup4` dependencies. It's not ideal, and maintainers [don't like](https://github.com/NixOS/nixpkgs/pull/138059#issuecomment-921247123) this workaround, but it works and doesn't trigger many rebuilds. Drop this content in your `~/.config/nixpkgs/overlays/bs4.nix`:
```
self: super:
let
  lib = super.lib;
in
rec {
  python39 = super.python39.override {
    packageOverrides = self: super: {
      beautifulsoup4 = super.beautifulsoup4.overrideAttrs (old: {
        propagatedBuildInputs = lib.remove super.lxml old.propagatedBuildInputs;
      });
    };
  };
  python39Packages = python39.pkgs;
}
```
and it should work. Replace `python39` if you want to use different base python version.
