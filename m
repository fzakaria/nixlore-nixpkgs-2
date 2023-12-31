From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8152-udev-rules: init at 2.16.3.20221209
Date: Sun, 31 Dec 2023 13:03:54 +0000
Message-ID: <240973.rc1438881084@nixpkgs.nixlore.dev>
In-Reply-To: <240973.patch.dfa0aa1a464b@nixpkgs.nixlore.dev>
References: <240973@nixpkgs.nixlore.dev> <240973.patch.dfa0aa1a464b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240973#discussion_r1438881084
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8152-udev-rules/default.nix b/pkgs/os-specific/linux/r8152-udev-rules/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/lib/udev/rules.d
> +    cp 50-usb-realtek-net.rules $out/lib/udev/rules.d/
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Udev rules for Realtek RTL8152/RTL8153 USB Ethernet adapters.";

```suggestion
    description = "Udev rules for Realtek RTL8152/RTL8153 USB Ethernet adapters";
```
we don't want a dot here.
