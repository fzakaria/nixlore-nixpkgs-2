From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious messages when setting environment.usrbinenv to null
Date: Sun, 15 Oct 2023 15:21:31 +0000
Message-ID: <260658.c1763422525@nixpkgs.nixlore.dev>
In-Reply-To: <260658@nixpkgs.nixlore.dev>
References: <260658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260658#issuecomment-1763422525
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, something like
```nix
  system.activationScripts.usrbinenv =
    lib.mkIf (config.environment.usrbinenv == null) (
      lib.mkForce ''
        rm -f /usr/bin/env
        if test -e /usr/bin; then
          rmdir --ignore-fail-on-non-empty /usr/bin
        fi
        if test -e /usr; then
          rmdir --ignore-fail-on-non-empty /usr
        fi
      ''
    );
```
works fine.

I think `-e` is preferable to `-d` as we might want to warn if either `/usr/bin` or `/bin` are files rather than silently ignore.
