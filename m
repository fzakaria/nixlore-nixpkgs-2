From: "allusive-dev" <allusive-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] picom-allusive: init for 0.3.1
Date: Sun, 01 Oct 2023 21:30:21 +0000
Message-ID: <257979.c1742207872@nixpkgs.nixlore.dev>
In-Reply-To: <257979@nixpkgs.nixlore.dev>
References: <257979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257979#issuecomment-1742207872
X-GitHub-Login: allusive-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you try this out locally?

Yes I have tested the package locally. I used nix overlays to test my package as seen below.
(dont worry about the hash being empty)
```
nixpkgs.overlays = [
  (self: super: {
    picom = super.picom.overrideAttrs (oldAttrs: rec {
      pname = "picom-allusive";
      version = "0.3.1";
      src = self.fetchFromGitHub {
        owner = "allusive-dev";
        repo = "picom-allusive";
        rev = version;
        hash = "";
      };
      postInstall = ''
        chmod +x $out/bin/picom-trans
      '' + oldAttrs.postInstall;
    });
  })
];
services.picom.enable = true
```
@cafkafk
