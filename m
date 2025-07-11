From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Fri, 11 Jul 2025 14:01:16 +0000
Message-ID: <239198.c3062458532@nixpkgs.nixlore.dev>
In-Reply-To: <239198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#issuecomment-3062458532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used the following in my config:

```nix
      package = let
        # hacks around hardcoded caBundle override from
        # https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/nextcloud.nix#L13-L15
        pkg = (pkgs.compressDrvWeb (pkgs.nextcloud31.override {
          inherit (config.security.pki) caBundle;
        }) {
          extraFindOperands = ''-not -iregex ".*(\/apps\/.*\/l10n\/).*"'';
        }).overrideAttrs ({ passthru, ...}: {
          passthru = passthru // {
            override = _: pkg;
          };
        });
      in
        pkg;
```
