From: "singron" <singron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flexget requires transmission-rpc>=4.1.4,<5.0.0
Date: Mon, 02 Oct 2023 01:40:40 +0000
Message-ID: <258504.c1742294085@nixpkgs.nixlore.dev>
In-Reply-To: <258504@nixpkgs.nixlore.dev>
References: <258504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258504#issuecomment-1742294085
X-GitHub-Login: singron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:

1. Save the last transmission-rpc 4 version in nixpkgs to transmission-rpc-4.nix: [link](https://raw.githubusercontent.com/NixOS/nixpkgs/35e670cae6bc4b7113efc9cdc8fe552dee3e896b/pkgs/development/python-modules/transmission-rpc/default.nix)
2. Add it to an overlay
```nix
let pyOverlay = python-self: python-super: {
    # Flexget requires transmission-rpc 4, but nixpkgs uses v7
    # https://github.com/NixOS/nixpkgs/issues/258504
    transmission-rpc = python-self.callPackage ./transmission-rpc-4.nix {};
  };
in
self: super: {
  python3 = super.python3.override { packageOverrides = pyOverlay; };
}

```
