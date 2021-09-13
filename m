From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 92 on Sway - Menus are invisible and freeze the whole UI
Date: Mon, 13 Sep 2021 17:07:46 +0000
Message-ID: <137649.c918395772@nixpkgs.nixlore.dev>
In-Reply-To: <137649@nixpkgs.nixlore.dev>
References: <137649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137649#issuecomment-918395772
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, this overlay fully fixes the issues while we wait on a new release:

```Nix
self: super: {
  firefox-unwrapped = super.firefox-unwrapped.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [
      (self.fetchpatch {
        url = "https://hg.mozilla.org/integration/autoland/raw-rev/3b856ecc00e4";
        sha256 = "sha256-d8IRJD6ELC3ZgEs1ES/gy2kTNu/ivoUkUNGMEUoq8r8=";
      })
      (self.fetchpatch {
        url = "https://hg.mozilla.org/mozilla-central/raw-rev/51c13987d1b8";
        sha256 = "sha256-C2jcoWLuxW0Ic+Mbh3UpEzxTKZInljqVdcuA9WjspoA=";
      })
    ];
  });
}
```

I'm going to make a PR adding this to our pkg for now.
