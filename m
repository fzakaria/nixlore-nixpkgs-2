From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Wed, 20 Jul 2022 22:31:45 +0000
Message-ID: <182058.c1190825822@nixpkgs.nixlore.dev>
In-Reply-To: <182058@nixpkgs.nixlore.dev>
References: <182058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182058#issuecomment-1190825822
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect we need to adapt below to avoid removed `localSystem` parameter:
```nix
      stdenvBootstrapTools = with lib;
        genAttrs systemsWithAnySupport
          (system: {
            inherit
              (import ../stdenv/linux/make-bootstrap-tools.nix {
                localSystem = { inherit system; };
              })
              dist test;
          })
```
