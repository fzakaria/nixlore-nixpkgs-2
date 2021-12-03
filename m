From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ksysguard throw message is not helpful
Date: Fri, 03 Dec 2021 15:18:15 +0000
Message-ID: <148452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148452
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just upgraded to 21.11 and tried to build my NixOS config which resulted in

```
building Nix...
building the system configuration...
error: ksysguard has been replaced with plasma-systemmonitor
```
- The throw has been introduced via https://github.com/NixOS/nixpkgs/commit/2a4d13f8da47dd6ee6eb331adaf96127ca37ae75
- My config doesn't reference `ksysguard` directly so the dependency must be coming from elsewhere (ultimately doesn't matter for my suggestion)

### Expected behavior
 My suggestion would be to turn the error message into something more useful. Right now it doesn't provide any context or help to the user whatsoever.

Obviously we can't throw with an indication of where the `ksysguard` dependency comes from but the commit message and the code both indicate a workaround and my suggestion would be to also provide this to the user.

Maybe something like:

```nix
    } // lib.optionalAttrs (config.allowAliases or true) {
      ksysguard = throw "ksysguard has been replaced with plasma-systemmonitor. Please rename occurrences in your config or set allowAliases=true";
    };
```

### Notify maintainers
@alyssais

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148452
