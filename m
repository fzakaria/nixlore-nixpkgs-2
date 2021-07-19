From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops-1.7: no longer builds on master and 21.05
Date: Mon, 19 Jul 2021 15:28:28 +0000
Message-ID: <127423.c882642491@nixpkgs.nixlore.dev>
In-Reply-To: <127423@nixpkgs.nixlore.dev>
References: <127423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127423#issuecomment-882642491
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone else hits this and can't upgrade yet, I've written an overlay that applies the new package:

```nix

self: super:

let
  # this is needed until haskell.nix bumps 21.05 channel
  python = super.python.override {
    packageOverrides = self: super: {
      certifi = self.callPackage ./certifi.nix {};
    };
  };
in
{
  python2Packages = python.pkgs;

  datadog-integrations-core = extras:
    super.callPackage (super.path + "/pkgs/tools/networking/dd-agent/integrations-core.nix")
      {
        python = python;
        extraIntegrations = extras;
      };
}
```
