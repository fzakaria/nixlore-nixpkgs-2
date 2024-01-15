From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman cannot be downloaded from nixpkgs.
Date: Mon, 15 Jan 2024 13:17:16 +0000
Message-ID: <259147.c1892160981@nixpkgs.nixlore.dev>
In-Reply-To: <259147@nixpkgs.nixlore.dev>
References: <259147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259147#issuecomment-1892160981
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I have to use postman at work.

If it serves to anyone, this overlay has been saving me for a while:

```nix
{ pkgs, inputs, system, ... }:

{
  nixpkgs.overlays = [
    (final: prev: {
      postman = prev.postman.overrideAttrs(old: rec {
        version = "20231205182607";
        src = final.fetchurl {
          url = "https://web.archive.org/web/${version}/https://dl.pstmn.io/download/latest/linux_64";
          sha256 = "sha256-PthETmSLehg6eWpdDihH1juwiyZdJvzr+qyG2YYuEZI=";
          name = "${old.pname}-${version}.tar.gz";
        };
      });
    })
  ];
}
```

Update: Switching to a newer release (December), that's availiable on archive.org.
