From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] friture: pin Python to 3.9
Date: Sat, 25 Jun 2022 00:29:43 +0000
Message-ID: <178854.c1166152326@nixpkgs.nixlore.dev>
In-Reply-To: <178854@nixpkgs.nixlore.dev>
References: <178854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178854#issuecomment-1166152326
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be better to do this via an override in `packages-all.nix` so that we don't explicitly define a version inside a derivation? Something like:
```nix
  friture = libsForQt5.callPackage ../applications/audio/friture { 
    python3Packages = python39Packages;
  };
```
