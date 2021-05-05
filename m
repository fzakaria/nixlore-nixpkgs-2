From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] build jellyfin from source, jellyfin: 10.7.2 -> 10.7.5
Date: Wed, 05 May 2021 07:26:40 +0000
Message-ID: <120344.c832474078@nixpkgs.nixlore.dev>
In-Reply-To: <120344@nixpkgs.nixlore.dev>
References: <120344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120344#issuecomment-832474078
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To use this package when it is fully merged inside the Nixpkgs repo, will there be the need to alter the configuration of Jellyfin inside the nix files ? (I know that the answer to this question, depends on the configuration file however in my case, I'm under the assumption that I'm using the latest unstable Jellyfin from the unstable Nixpkgs repo).

Like this :
```nix
{config, pkgs,  ...}:
let pkgUnstable = import <nixos-unstable> { config = { allowUnfree = true; }; };
in {
    services.jellyfin.package = pkgsUnstable.jellyfin;
    ...
}
```
