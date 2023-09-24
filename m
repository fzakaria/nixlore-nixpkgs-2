From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3 "Found duplicated packages in closure"
Date: Sun, 24 Sep 2023 20:35:25 +0000
Message-ID: <255810.c1732663617@nixpkgs.nixlore.dev>
In-Reply-To: <255810@nixpkgs.nixlore.dev>
References: <255810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255810#issuecomment-1732663617
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please post a reproducer which can be run in the nixpkgs dir

Certainly!  Sorry I should have done this with the initial post.

```nix
# foo.nix
{pkgs ? import ./. {}}: let
  python3 = pkgs.python3.override {
    packageOverrides = final: prev: {
      certifi = prev.certifi.override {
        cacert = pkgs.cacert.override {
          # openssl genrsa -out my_ca.crt 2048
          extraCertificateFiles = [./my_ca.crt];
        };
      };
    };
  };
in
  python3.pkgs.pyjwt
```
