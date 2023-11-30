From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: enable function subdirs
Date: Thu, 30 Nov 2023 19:15:41 +0000
Message-ID: <242678.c1834401256@nixpkgs.nixlore.dev>
In-Reply-To: <242678@nixpkgs.nixlore.dev>
References: <242678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242678#issuecomment-1834401256
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm by manually reverting the change, the hot startup time is down to ~1 sec:

```nix
  nixpkgs.overlays = [
    (final: prev: {
      zsh = prev.zsh.overrideAttrs (old: {
        configureFlags = [
          "--enable-maildir-support"
          "--enable-multibyte"
          "--with-tcsetpgrp"
          "--enable-pcre"
          "--enable-zshenv=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/etc/zshenv"
          "--disable-site-fndir"
          # "--enable-function-subdirs"
        ];
      });
    })
  ];
```
