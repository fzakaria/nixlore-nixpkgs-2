From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add build option for JPEG XL image format
Date: Thu, 23 Sep 2021 16:23:12 +0000
Message-ID: <139160.c925966499@nixpkgs.nixlore.dev>
In-Reply-To: <139160@nixpkgs.nixlore.dev>
References: <139160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139160#issuecomment-925966499
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mh how would I verify that `imagemagick6` builds with JXL support? I did:

```
$ nix build --impure --expr 'let pkgs = import ./. { }; in pkgs.imagemagick.override { inherit (pkgs) libjxl; }'

$ ./result/bin/identify -list format | rg JXL
      JXL* rw-   JPEG XL (ISO/IEC 18181)

$ nix build --impure --expr 'let pkgs = import ./. { }; in pkgs.imagemagick6.override { inherit (pkgs) libjxl; }'

$ ./result/bin/identify -list format | rg JXL
```

But it couldn't find anything for the latter output.
