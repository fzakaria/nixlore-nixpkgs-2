From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qFlipper: re-init at 0.8.2
Date: Fri, 11 Feb 2022 00:27:52 +0000
Message-ID: <159057.rc804263108@nixpkgs.nixlore.dev>
In-Reply-To: <159057.rc804246308@nixpkgs.nixlore.dev>
References: <159057@nixpkgs.nixlore.dev> <159057.rc804246308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159057#discussion_r804263108
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qflipper/default.nix b/pkgs/tools/misc/qflipper/default.nix
> @@ -1,31 +1,113 @@
> [...]
> +    #Flipper Zero DFU
> +    SUBSYSTEMS=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", ATTRS{manufacturer}=="STMicroelectronics", TAG+="uaccess"
> +  '';
> +
> +in
> +mkDerivation {
> +  name = "qFlipper";
> +  inherit version;

I don't particularly like using `rec`, find it way nicer to have frequently changed stuff in `let` section.
Also, qFlipper is the name of a package, I wouldn't change that.
