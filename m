From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: move the systems variable into lib.systems
Date: Fri, 06 May 2022 17:03:35 +0000
Message-ID: <119913.c1119819355@nixpkgs.nixlore.dev>
In-Reply-To: <119913@nixpkgs.nixlore.dev>
References: <119913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119913#issuecomment-1119819355
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similiar issue and now I use this:
```nix
{
  legacyPackages = lib.attrsets.mapAttrs
    (system: pkgs: pkgs.appendOverlays [ self.overlay ])
    (builtins.removeAttrs nixpkgs.legacyPackages [
      "armv6l-linux"
      "mipsel-linux"
    ]);
}
```
