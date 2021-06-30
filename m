From: "pecigonzalo" <pecigonzalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2: broken by recent upgrade of python3Packages.awscrt
Date: Wed, 30 Jun 2021 13:24:54 +0000
Message-ID: <128665.c871402313@nixpkgs.nixlore.dev>
In-Reply-To: <128665@nixpkgs.nixlore.dev>
References: <128665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128665#issuecomment-871402313
X-GitHub-Login: pecigonzalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this temporarly doing:
```
self: super:
{
  awscli2 = super.awscli2.overrideAttrs (old: {
    postPatch = ''
      substituteInPlace setup.py --replace "awscrt==0.11.13" "awscrt>=0.11.13"
      substituteInPlace setup.py --replace "colorama>=0.2.5,<0.4.4" "colorama>=0.2.5"
      substituteInPlace setup.py --replace "cryptography>=3.3.2,<3.4.0" "cryptography>=3.3.2"
      substituteInPlace setup.py --replace "docutils>=0.10,<0.16" "docutils>=0.10"
      substituteInPlace setup.py --replace "ruamel.yaml>=0.15.0,<0.16.0" "ruamel.yaml>=0.15.0"
      substituteInPlace setup.py --replace "wcwidth<0.2.0" "wcwidth"
    '';
  });
}

```
in my `~/.config/nixpkgs/overlays/awscli2.nix`.

(I use `home-manager`)
