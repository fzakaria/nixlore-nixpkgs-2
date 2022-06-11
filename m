From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] streamdeck-ui: init at 2.0.4
Date: Sat, 11 Jun 2022 00:49:36 +0000
Message-ID: <176830.rc894954954@nixpkgs.nixlore.dev>
In-Reply-To: <176830.patch.af3bded6a332@nixpkgs.nixlore.dev>
References: <176830@nixpkgs.nixlore.dev> <176830.patch.af3bded6a332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176830#discussion_r894954954
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    in
> +      ''
> +        mkdir -p "$out/etc/udev/rules.d"
> +        cp ${writeText udevRulesName udevRules} $out/etc/udev/rules.d/${udevRulesName}
> +      '';
> +
> +  # Help the 'streamdeck' library find libhidapi-libusb
> +  qtWrapperArgs = [ "--prefix LD_LIBRARY_PATH : ${pkgs.hidapi}/lib" ];

Is this the right approach? The `streamdeck` library [uses CDLL to load `libhidapi-libusb`](https://github.com/abcminiuser/python-elgato-streamdeck/blob/3fd78df3f8d89a3e37f4f146dc92b91bb9842037/src/StreamDeck/Transport/LibUSBHIDAPI.py#L39).
