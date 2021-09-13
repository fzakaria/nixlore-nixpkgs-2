From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 92 on Sway - Menus are invisible and freeze the whole UI
Date: Mon, 13 Sep 2021 16:05:29 +0000
Message-ID: <137649.c918344112@nixpkgs.nixlore.dev>
In-Reply-To: <137649@nixpkgs.nixlore.dev>
References: <137649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137649#issuecomment-918344112
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~You should be able to use this overlay to work around the issue for now:~ This partially fixes it

```Nix
self: super: {
  firefox-unwrapped = super.firefox-unwrapped.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [
      (self.fetchpatch {
        url = "https://hg.mozilla.org/integration/autoland/raw-rev/3b856ecc00e4";
        sha256 = "sha256-d8IRJD6ELC3ZgEs1ES/gy2kTNu/ivoUkUNGMEUoq8r8=";
      })
    ];
  });
}
```
