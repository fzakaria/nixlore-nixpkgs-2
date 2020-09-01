From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numworks: init udev rules and module
Date: Tue, 01 Sep 2020 06:28:15 +0000
Message-ID: <96831.rc480871226@nixpkgs.nixlore.dev>
In-Reply-To: <96831.patch.e5bb747c9d91@nixpkgs.nixlore.dev>
References: <96831@nixpkgs.nixlore.dev> <96831.patch.e5bb747c9d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96831#discussion_r480871226
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/numworks-udev-rules/default.nix b/pkgs/os-specific/linux/numworks-udev-rules/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  installPhase = ''
> +    install -Dm 644 "${udevRules}" "$out/lib/udev/rules.d/50-numworks-calculator.rules"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Udev rules for Numworks calculators";
> +    homepage = "https://numworks.com";
> +    license = licenses.gpl3;

`gpl3` is deprecated, use `gpl3Only` or `gpl3Plus` (if the software is licensed under the GPL3 or at the user's option a later version). You can find a more extensive description here:

https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/
