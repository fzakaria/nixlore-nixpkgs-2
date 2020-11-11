From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 6.6.0 -> 6.8.0
Date: Wed, 11 Nov 2020 18:42:46 +0000
Message-ID: <103309.c725593887@nixpkgs.nixlore.dev>
In-Reply-To: <103309@nixpkgs.nixlore.dev>
References: <103309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103309#issuecomment-725593887
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the meson build system looks complex (too much for me to patch at least) so instead I've just patched our current libvirtd to fix my current  issue:
```
  patches = [
    (fetchpatch {
      name = "fix-cow-on-write";
      url = "https://github.com/libvirt/libvirt/commit/2edd63a0dbd445112db23596ee0128521e8f1ff5.patch";
      sha256 = "sha256-rYJ3WLk5evyglv1BZDJh9I8/tnMV5xBpX1c/7/V3xHw=";
    })
  ];
```

feel free to pickup.
