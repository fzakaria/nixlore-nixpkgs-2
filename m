From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencbm: init at 0.4.99.103
Date: Sun, 19 Dec 2021 17:59:18 +0000
Message-ID: <151349.rc771981830@nixpkgs.nixlore.dev>
In-Reply-To: <151349.patch.d7781bebeec3@nixpkgs.nixlore.dev>
References: <151349@nixpkgs.nixlore.dev> <151349.patch.d7781bebeec3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151349#discussion_r771981830
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/opencbm/default.nix b/pkgs/tools/misc/opencbm/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  makeFlags = "PREFIX=$(out) ETCDIR=$(out)/etc UDEVRULESDIR=$(out)/etc/udev/rules.d/ LDCONFIG=true";
> +  installTargets = "install-all";
> +  buildInputs = [ pkg-config libusb1 cc65 ncurses ];
> +
> +  meta = with lib; {
> +    description = ''
> +      OpenCBM provides an interface to the Commodore's IEC bus making it possible to control disk drives and printers.
> +    '';

```suggestion
    description = "Kernel driver and development library to control serial CBM devices";
    longDescription = ''
       Win 7/8/10, and Linux/i386/AMD64 kernel driver and development library to 
       control serial CBM devices, such as the Commodore 1541 disk drive, connected 
       to the PC's parallel port via a XM1541 or XA1541 cable. Fast disk copier included. 
       Successor of cbm4linux. Also supports the XU1541 and the XUM1541 devices 
       (a.k.a. "ZoomFloppy").
    '';
```

`description` short.
`longDescription` 80 column limit
