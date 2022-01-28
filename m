From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Fri, 28 Jan 2022 13:05:55 +0000
Message-ID: <156663.c1024196799@nixpkgs.nixlore.dev>
In-Reply-To: <156663@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#issuecomment-1024196799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also breaks simple overlays when nixUnstable was used. Now you need to append it to nixVersions.

Edit:

I am not really satisfied with this change. This wasn't really necessary.

```nix
final: prev: {
  # use unstable nix-env to surpress warning messages about new settings
  nixVersions = prev.nixVersions // {
    unstable = prev.nixVersions.unstable.overrideAttrs (oldAttrs: with final;rec {
      patches = oldAttrs.patches ++ [
        ....
      ];
    });
  };
} 
```
