From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfcj430w-cupswrapper: init at 3.0.0-1
Date: Wed, 28 Sep 2022 22:34:40 +0000
Message-ID: <123305.rc982914338@nixpkgs.nixlore.dev>
In-Reply-To: <123305.patch.a60a3555ce42@nixpkgs.nixlore.dev>
References: <123305@nixpkgs.nixlore.dev> <123305.patch.a60a3555ce42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123305#discussion_r982914338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcj430wcupswrapper/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    mkdir -p $TARGETFOLDER
> +
> +    cp brcupsconfig/brcupsconfpt1 $TARGETFOLDER
> +    cp cupswrapper/cupswrappermfcj430w $TARGETFOLDER/
> +    cp ppd/brother_mfcj430w_printer_en.ppd $TARGETFOLDER/
> +
> +    mkdir -p $CUPSPPD_DIR
> +    ln -s $TARGETFOLDER/brother_mfcj430w_printer_en.ppd $CUPSPPD_DIR

```suggestion
    mkdir -p $out/opt/brother/Printers/mfcj430w/cupswrapper/ $out/share/cups/model
    cp brcupsconfig/brcupsconfpt1 cupswrapper/cupswrappermfcj430w ppd/brother_mfcj430w_printer_en.ppd $out/opt/brother/Printers/mfcj430w/cupswrapper/
    
    ln -s $TARGETFOLDER/brother_mfcj430w_printer_en.ppd $out/lib/cups/filter
```
Do we really need $out/opt?
