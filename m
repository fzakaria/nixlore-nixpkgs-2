From: "yeus" <yeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yed: cannot build derivation "cannot find zipfile directory"
Date: Mon, 10 Feb 2025 06:49:26 +0000
Message-ID: <107756.c2647089433@nixpkgs.nixlore.dev>
In-Reply-To: <107756@nixpkgs.nixlore.dev>
References: <107756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107756#issuecomment-2647089433
X-GitHub-Login: yeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and here is a workaround for these situations..   But it wold be great, if we could somehow automate this?

```
  myyed = pkgs-unstable.yed.overrideDerivation (old: rec {
    version = "3.25.1";
    src = pkgs-unstable.fetchzip {
      url = "https://www.yworks.com/resources/yed/demo/yEd-3.25.1.zip";
      sha256 = "sha256-CDciM2IW+nocbFMVmTXMWh2eYcDAMZ+lxsg/Rb7KRgo=";
    };
  });
```
