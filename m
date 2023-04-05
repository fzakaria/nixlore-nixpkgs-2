From: "michaelglass" <michaelglass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux term info isn't defined on mac, so default tmux package has unexpected behavior
Date: Wed, 05 Apr 2023 10:04:29 +0000
Message-ID: <204144.c1497234954@nixpkgs.nixlore.dev>
In-Reply-To: <204144@nixpkgs.nixlore.dev>
References: <204144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204144#issuecomment-1497234954
X-GitHub-Login: michaelglass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my workaround overlay looks like this:

```nix
self: super:

# this is a workaround for https://github.com/NixOS/nixpkgs/issues/204144
let
  tmuxWithScreen256color = super.tmux.overrideAttrs (oldAttrs: {
    configureFlags = oldAttrs.configureFlags ++ [ "--with-TERM=screen-256color" ];
  });
in
{
  tmux = tmuxWithScreen256color;
}
```
