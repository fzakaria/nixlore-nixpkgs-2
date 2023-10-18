From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indilib: 2.0.3 -> 2.0.5
Date: Wed, 18 Oct 2023 09:46:18 +0000
Message-ID: <258725.c1768081810@nixpkgs.nixlore.dev>
In-Reply-To: <258725@nixpkgs.nixlore.dev>
References: <258725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258725#issuecomment-1768081810
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails on ofborg with:
```
       > error: auto-patchelf could not satisfy dependency liburjtag.so.0 wanted by /nix/store/m24wnbdzz8sn6w3vkbrbq1ii61yabh57-indi-firmware-2.0.4/lib/libahp_xc.so.1.2.5
       > error: auto-patchelf could not satisfy dependency libdfu.so.1 wanted by /nix/store/m24wnbdzz8sn6w3vkbrbq1ii61yabh57-indi-firmware-2.0.4/lib/libahp_xc.so.1.2.5
       > error: auto-patchelf could not satisfy dependency libusb-0.1.so.4 wanted by /nix/store/m24wnbdzz8sn6w3vkbrbq1ii61yabh57-indi-firmware-2.0.4/lib/libahp_xc.so.1.2.5
       > error: auto-patchelf could not satisfy dependency libftdi.so.1 wanted by /nix/store/m24wnbdzz8sn6w3vkbrbq1ii61yabh57-indi-firmware-2.0.4/lib/libahp_xc.so.1.2.5

```
libdfu is currently not in nixpkgs
I think we need to add `-DWITH_AHP_XC=off` to cmakeFlags for now. (in indi-firmware.nix)
