From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2 build fails on nixpkgs-unstable on Darwin
Date: Fri, 25 Jun 2021 22:04:45 +0000
Message-ID: <127982.c868856130@nixpkgs.nixlore.dev>
In-Reply-To: <127982@nixpkgs.nixlore.dev>
References: <127982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127982#issuecomment-868856130
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just revert to a previous commit instead (same version even):

```nix
{
  nixpkgs.overlays = [
    (
      self: super: {
        # https://github.com/NixOS/nixpkgs/issues/127982
        awscli2 = (
          import (
            builtins.fetchTarball {
              url =
                "https://github.com/NixOS/nixpkgs/archive/a81163d83b6ede70aa2d5edd8ba60062ed4eec74.tar.gz";
              sha256 = "0xwi0m97xgl0x38kf9qq8m3ismcd7zajsmb82brfcxw0i2bm3jyl";
            }
          ) { config = { allowUnfree = true; }; }
        ).awscli2;
      }
    )
  ];
}
```
