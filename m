From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix tpm2 driver init
Date: Mon, 16 Jan 2023 00:16:41 +0000
Message-ID: <210896.c1383296971@nixpkgs.nixlore.dev>
In-Reply-To: <210896@nixpkgs.nixlore.dev>
References: <210896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210896#issuecomment-1383296971
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with 
```
  systemd.package = pkgs.systemd.overrideAttrs (attrs: {
    patches = attrs.patches ++ [ ./0001-tpm2_context_init-fix-driver-name-checking.patch ];
  });
  boot.initrd.systemd.package = pkgs.systemdStage1.overrideAttrs (attrs: {
    patches = attrs.patches ++ [ ./0001-tpm2_context_init-fix-driver-name-checking.patch ];
  });
```
Both automatic decryption and enrollment works correctly.
