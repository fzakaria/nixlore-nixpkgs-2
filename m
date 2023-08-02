From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: whipper: FileNotFoundError when using `whipper cd rip`
Date: Wed, 02 Aug 2023 14:53:50 +0000
Message-ID: <246675.c1662361353@nixpkgs.nixlore.dev>
In-Reply-To: <246675@nixpkgs.nixlore.dev>
References: <246675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246675#issuecomment-1662361353
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gave it a try with the following in my home-manager config:

```nix
  customNixpkgs = import (pkgs.fetchFromGitHub {
    owner = "emilazy";
    repo = "nixpkgs";
    rev = "cdrdao-fixes";
    sha256 = "sha256-1G1BA72mVpwo6r5lT3D1OBw/+7ujOiN0CoVp2AztgfU=";
  }) {system = pkgs.system;};

  whipperCustom = customNixpkgs.whipper;
```

I was able to successfully rip a CD so the patch seems to be effective. :partying_face:
