From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flexget: make it RFC42 compliant
Date: Sat, 22 Mar 2025 02:06:01 +0000
Message-ID: <208199.c2744893695@nixpkgs.nixlore.dev>
In-Reply-To: <208199@nixpkgs.nixlore.dev>
References: <208199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208199#issuecomment-2744893695
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just came across this and realised I had hacked something similar in my config:

```
        flexget.config = pkgs.lib.readFile (pkgs.runCommandLocal "config-checked.yml"
            { nativeBuildInputs = [ config.services.flexget.package ]; } ''
              config=${./flexget/config.yml}
              echo "$config"
              flexget -c "$config" check
              cp "$config" "$out"
            '');
```

I might try to finish up the PR at some point, unless anyone else wants to.

> First however, would you consider adding a way to specify secrets out-of-store? Flexget configs tend to contain username and passwords which are best kept out of the nix store.

I was able to store some secrets in the store with e.g. `transmission.netrc`.  I do still have some urls with tokens in them, which is unfortunate.  Is that the sort of thing you were thinking of?

Without changes to flexget, the best option might be to do string substitution from a secrets file at start/reload.
