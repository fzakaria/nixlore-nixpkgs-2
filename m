From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-canary: 0.0.131 -> 0.0.132
Date: Wed, 12 Jan 2022 06:13:08 +0000
Message-ID: <154698.c1010674351@nixpkgs.nixlore.dev>
In-Reply-To: <154698@nixpkgs.nixlore.dev>
References: <154698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154698#issuecomment-1010674351
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, checked the hash is right and tested locally with an overlay with the same change.

```
(final: prev: {
        discord-canary = let version = "0.0.132"; in
          prev.discord-canary.overrideAttrs (prev: {
            inherit version;
            src = builtins.fetchurl {
              url = "https://dl-canary.discordapp.net/apps/linux/${version}/discord-canary-${version}.tar.gz";
              sha256 = "1jjbd9qllgcdpnfxg5alxpwl050vzg13rh17n638wha0vv4mjhyv";
            };
          });
      })
```
