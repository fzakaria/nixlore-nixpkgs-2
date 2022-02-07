From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.62 -> 5.63
Date: Mon, 07 Feb 2022 15:42:22 +0000
Message-ID: <158482.c1031610462@nixpkgs.nixlore.dev>
In-Reply-To: <158482@nixpkgs.nixlore.dev>
References: <158482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158482#issuecomment-1031610462
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally by overriding:

```
let _bluez = pkgs.bluez.overrideAttrs(old: {
      name = "bluez-5.63";
      version = "5.63";
      src = pkgs.fetchurl {
        url = "mirror://kernel/linux/bluetooth/bluez-5.63.tar.xz";
        sha256 = "sha256-k0nhHoFguz1yCDXScSUNinQk02kPUonm22/gfMZsbXY=";
      };
    });
in {
  hardware.bluetooth = {
    enable = true;
    package = _bluez;
  };
}
```
