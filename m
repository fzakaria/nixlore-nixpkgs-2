From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8152-udev-rules: init at 2.16.3.20221209
Date: Sun, 31 Dec 2023 13:06:07 +0000
Message-ID: <240973.rc1438881326@nixpkgs.nixlore.dev>
In-Reply-To: <240973.patch.dfa0aa1a464b@nixpkgs.nixlore.dev>
References: <240973@nixpkgs.nixlore.dev> <240973.patch.dfa0aa1a464b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240973#discussion_r1438881326
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8152-udev-rules/default.nix b/pkgs/os-specific/linux/r8152-udev-rules/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # We don't want to build the kernel module
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/lib/udev/rules.d
> +    cp 50-usb-realtek-net.rules $out/lib/udev/rules.d/
> +    runHook postInstall

```suggestion
    runHook preInstall

    mkdir -p $out/lib/udev/rules.d
    cp 50-usb-realtek-net.rules $out/lib/udev/rules.d/

    runHook postInstall
```
just a formatting nit, and you can add it since you have to touch the file anyways.
