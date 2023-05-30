From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs refactor
Date: Tue, 30 May 2023 01:56:03 +0000
Message-ID: <233301.c1567661913@nixpkgs.nixlore.dev>
In-Reply-To: <233301@nixpkgs.nixlore.dev>
References: <233301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233301#issuecomment-1567661913
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you accidentally fixed a packaging bug where `gpm` wasn't enabled even though `withGpm` was set to true:
```
- /nix/store/0s3aqz3jz2k59c4sb13l0w9xrwlkr5wm-emacs-28.2.drv:{out}
+ /nix/store/by71r381w7b28zgclpxiapr4rjka31mw-emacs-28.2.drv:{out}
• The set of input derivation names do not match:
    + gpm-unstable-2020-06-17
• The input derivation named `source` differs
  - /nix/store/ymsm3vfq4jjzvn4i4na2v18b9bsjqm70-source.drv:{out}
  + /nix/store/f3ks0dhgixhsdgm8k9sk9ipf5606b3i6-source.drv:{out}
  • The environments do not match:
      - outputHashAlgo=sha256
• Skipping environment comparison
```

It goes to show how bug prone the previous setup was.
