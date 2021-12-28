From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: 2.3.3op2 -> 2.4.0
Date: Tue, 28 Dec 2021 09:53:01 +0000
Message-ID: <148611.c1001973896@nixpkgs.nixlore.dev>
In-Reply-To: <148611@nixpkgs.nixlore.dev>
References: <148611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148611#issuecomment-1001973896
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to test this PR with cups 2.4 inside a [nixos-shell](https://github.com/Mic92/nixos-shell) vm using this configuration:
```
  services.printing = {
    enable = true;
    drivers = with pkgs; [ foo2zjs ];
  };

  hardware.printers = {
    ensurePrinters = [
      {
        name = "Dell_1250c";
        location = "Home";
        deviceUri = "http://192.168.178.2:631/printers/Dell_1250c";
        model = "drv:///sample.drv/generic.ppd";
        ppdOptions = {
          PageSize = "A4";
        };
      }
      {
        name = "Dell_1250c_USB";
        location = "Home";
        deviceUri = "usb://Dell/1250c%20Color%20Printer?serial=YNP023240";
        model = "Dell-1250c.ppd.gz";
        ppdOptions = {
          PageSize = "A4";
        };
      }
    ];
    ensureDefaultPrinter = "Dell_1250c";
  };
```
Querying the cups admin page with curl:
```
curl -s localhost:631 | grep "2.4"
    <title>Home - CUPS 2.4.0</title>
```
Listing default printers
```
lpstat -p -d
printer Dell_1250c is idle.  enabled since Tue 28 Dec 2021 09:44:59 AM UTC
printer Dell_1250c_USB is idle.  enabled since Tue 28 Dec 2021 09:44:59 AM UTC
```
Printing a picture to the AirPrint network printer
```
lp -d Dell_1250c -o fit-to-page -o media=A4 scared_cat.png
```Printing a picture to the USB connected printer with a specific driver
```
lp -d Dell_1250c_USB -o fit-to-page -o media=A4 scared_cat.png
```Everything is working fine on my side :) Please review
