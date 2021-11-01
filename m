From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: pin aiounifi to v28
Date: Mon, 01 Nov 2021 16:58:51 +0000
Message-ID: <144119.c956407241@nixpkgs.nixlore.dev>
In-Reply-To: <144119@nixpkgs.nixlore.dev>
References: <144119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144119#issuecomment-956407241
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see the option description:

https://github.com/NixOS/nixpkgs/blob/f0869b1a2c0b150aac26e10bb5c2364ffb2e804f/nixos/modules/services/misc/home-assistant.nix#L185-L207

My personal package definition looks like this:

```nix
    package = (pkgs.home-assistant.override {
      extraPackages = ps: with ps; [ psycopg2 ];
    }).overrideAttrs (old: {
      patches = old.patches ++ [
        ./patches/mpd-browser.patch
        ./patches/warnwetter.patch
        ./patches/static-symlinks.patch
      ];
      doInstallCheck = false;
    });
```
