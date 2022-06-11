From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] streamdeck-ui: init at 2.0.4
Date: Sat, 11 Jun 2022 02:16:32 +0000
Message-ID: <177240.rc894964182@nixpkgs.nixlore.dev>
In-Reply-To: <177240.rc894963877@nixpkgs.nixlore.dev>
References: <177240@nixpkgs.nixlore.dev> <177240.rc894963877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177240#discussion_r894964182
X-GitHub-Login: dotlambda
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

You should hardcode the path to that library using a patch and `substituteAll`.
