From: "kingarrrt" <kingarrrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: enable function subdirs
Date: Sun, 03 Dec 2023 22:00:17 +0000
Message-ID: <242678.c1837613033@nixpkgs.nixlore.dev>
In-Reply-To: <242678@nixpkgs.nixlore.dev>
References: <242678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242678#issuecomment-1837613033
X-GitHub-Login: kingarrrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have a problem with this after upgrading to 23.11 - completion is broken.

An simpler overlay:

```nix
nixpkgs.overlays = [
  (final: prev: {
     zsh = prev.zsh.overrideAttrs (old: {
       configureFlags = builtins.filter (flag: flag != "--enable-function-subdirs") old.configureFlags;
     });
  })
];
```
