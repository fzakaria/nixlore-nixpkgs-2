From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easypdkprog: init at 1.2
Date: Sat, 27 Jun 2020 18:31:50 +0000
Message-ID: <91671.rc446553989@nixpkgs.nixlore.dev>
In-Reply-To: <91671.patch.a531363179ac@nixpkgs.nixlore.dev>
References: <91671@nixpkgs.nixlore.dev> <91671.patch.a531363179ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91671#discussion_r446553989
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/easypdkprog/default.nix b/pkgs/development/tools/misc/easypdkprog/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin/
> +    cp easypdkprog $out/bin/
> +  '';
> +
> +  postInstall = lib.optionalString stdenv.isLinux ''
> +    mkdir -p "$out/etc/udev/rules.d/"
> +    cp Linux_udevrules/70-stm32vcp.rules $out/etc/udev/rules.d/

```suggestion
    install -Dm644 -t $out/etc/udev/rules.d udevrules/70-stm32vcp.rules
```
