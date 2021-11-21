From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio seems to be disabled by default in Tor Browser
Date: Sun, 21 Nov 2021 01:21:19 +0000
Message-ID: <93316.c974736759@nixpkgs.nixlore.dev>
In-Reply-To: <93316@nixpkgs.nixlore.dev>
References: <93316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93316#issuecomment-974736759
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
(self: super: rec {
  tor-browser-pulse = (super.tor-browser-bundle-bin.override { pulseaudioSupport = true; mediaSupport = true; }).overrideAttrs (oldAttrs: rec {
    version = "10.5.10";
    lang = "en-US";
    src = super.fetchurl {
      url = "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz";
      sha256 = "0mvclh2f2lqj5kf98p0xdbaa6wxshwb8dkcna5sl561cw8nnayc2";
    };
  });
})
```
