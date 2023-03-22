From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add prependConfig option
Date: Wed, 22 Mar 2023 13:25:33 +0000
Message-ID: <216829.c1479564757@nixpkgs.nixlore.dev>
In-Reply-To: <216829@nixpkgs.nixlore.dev>
References: <216829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216829#issuecomment-1479564757
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In NixOS we compile modules into nginx to prevent this line. Is that not working for you?

@SuperSandro2000 Got you. Thanks for reviewing. I made an incorrect assumption about both how we deal with this in NixOS, and what is possible with the module I am trying to use. Looking at it with fresh eyes has helped. Dynamic compilation works fine for my use case, no idea what I was thinking.

In case anyone else gets confused like I was:

```nix
  package = if cfg.enableLDAP
            then (pkgs.nginx.override {
            modules = [
              (pkgs.stdenv.mkDerivation {
                name = "nginx-auth-ldap";
                src = inputs.nginx-auth-ldap;
                inputs = with pkgs; [
                  openldap
                  openssl
                ];
              })
            ];
          })
          else pkgs.nginx;
```
