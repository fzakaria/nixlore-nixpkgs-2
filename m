From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: init at 0.2.30
Date: Fri, 25 Mar 2022 21:10:12 +0000
Message-ID: <147388.c1079436448@nixpkgs.nixlore.dev>
In-Reply-To: <147388@nixpkgs.nixlore.dev>
References: <147388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147388#issuecomment-1079436448
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Which branch are you running?
> 
> 21.11
> 
> > Also, based in the ofborg output we will really need to restrict platforms... :(
> 
> Can't we just use different checksums for different platforms?

Indeed! The bot probably won't auto update it, but it may work, checkout these snippets.

For Go1.17 (file `pkgs/top-level/all-packages.nix`)

```
  argocd-autopilot = callPackage ../applications/networking/cluster/argocd-autopilot {
       buildGoModule = buildGo117Module;
  };
```

NOTE: Leave the header as buildGoModule instead of buildGo117Module.

For the vendor (file pkgs/applications/networking/cluster/argocd-autopilot/default.nix`):

```
{ lib, stdenv, buildGoModule, fetchFromGitHub }:
...
vendorSha256 = if stdenv.hostPlatform.system == "x86_64-darwin" then "" else "sha256-UqZB3PknZrcgClZjpuFr9iLu1netwauTg/LpWoIVB0I=";
...
```

Can you try and report?

Thanks!
