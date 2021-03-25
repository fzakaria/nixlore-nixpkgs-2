From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: DN42 root certificate
Date: Thu, 25 Mar 2021 06:49:32 +0000
Message-ID: <117530.c806407826@nixpkgs.nixlore.dev>
In-Reply-To: <117530@nixpkgs.nixlore.dev>
References: <117530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117530#issuecomment-806407826
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite sure if we even need a package for that?

Just put that on the dn42 wiki (maybe you can replace the AUR url even with something else)

```
{ pkgs, ... }: {
  security.pki.certificateFiles = [
    (pkgs.fetchurl {
      url = "https://aur.archlinux.org/cgit/aur.git/plain/dn42.crt?h=ca-certificates-dn42&id=646f7effb290adf25c7e9fea3b41bf055522ba29";
      name = "dn42.crt";
      sha256 = "sha256-wsMeC9/tlppSNZGrqfZFLAjv3AMj1KwIAWeh2XBpiYs=";
    })
  ];
}
```
