From: "valodzka" <valodzka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Debian package states that sandbox must equal false for it to work on Debian but issue does not exist
Date: Tue, 14 May 2024 08:32:43 +0000
Message-ID: <250382.c2109594977@nixpkgs.nixlore.dev>
In-Reply-To: <250382@nixpkgs.nixlore.dev>
References: <250382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250382#issuecomment-2109594977
X-GitHub-Login: valodzka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if this has been discussed elsewhere. I found a comment in Debian's /etc/nix/nix.conf, searched for an explanation, and only found this issue and a link on the web archive.

From my experiments, it works in most cases but breaks in some. For example, this derivation works on Debian without sandbox and on NixOS with sandbox, but fails on Debian with sandbox:

``` language=nix
  initDb = pkgs.stdenv.mkDerivation {
    buildInputs = [pkgs.postgresql_16];
    name = "init-db";
    phases = ["buildPhase"];
    buildPhase = ''
      initdb $out
    '';
  };
```
