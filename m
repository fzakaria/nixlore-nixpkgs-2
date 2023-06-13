From: "MaeIsBad" <MaeIsBad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: backport bcache checksum patches
Date: Tue, 13 Jun 2023 19:25:21 +0000
Message-ID: <235815.c1589894728@nixpkgs.nixlore.dev>
In-Reply-To: <235815@nixpkgs.nixlore.dev>
References: <235815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235815#issuecomment-1589894728
X-GitHub-Login: MaeIsBad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone in need of a workaround you can use the systemd initrd with these patches applied to it's libuuid dependency

```
  boot.initrd.systemd.enable = true;
  # (*important*) needed by systemd initrd to support bcache
  boot.initrd.services.bcache.enable = true;
 
  boot.initrd.systemd.package = pkgs.systemdStage1.override {
    # sic
    libuuid = pkgs.util-linuxMinimal.overrideAttrs (prev: {
      patches =
        prev.patches
        ++ [
          # FIXME: backport bcache detection fixes, remove in next release
          (pkgs.fetchpatch {
            url = "https://github.com/util-linux/util-linux/commit/158639a2a4c6e646fd4fa0acb5f4743e65daa415.diff";
            hash = "sha256-9F1OQFxKuI383u6MVy/UM15B6B+tkZFRwuDbgoZrWME=";
          })
          (pkgs.fetchpatch {
            url = "https://github.com/util-linux/util-linux/commit/00a19fb8cdfeeae30a6688ac6b490e80371b2257.diff";
            hash = "sha256-w1S6IKSoL6JhVew9t6EemNRc/nrJQ5oMqFekcx0kno8=";
          })
        ];
    });
  };
```

Thanks @alois31 for posting this on the nixos matrix channel
