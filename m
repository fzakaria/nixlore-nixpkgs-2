From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easypdkprog: init at 1.2
Date: Sun, 28 Jun 2020 05:31:21 +0000
Message-ID: <91671.rc446602852@nixpkgs.nixlore.dev>
In-Reply-To: <91671.patch.a531363179ac@nixpkgs.nixlore.dev>
References: <91671@nixpkgs.nixlore.dev> <91671.patch.a531363179ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91671#discussion_r446602852
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/easypdkprog/default.nix b/pkgs/development/tools/misc/easypdkprog/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dm755 -t $out/bin easypdkprog
> +  '';
> +
> +  postInstall = lib.optionalString stdenv.isLinux ''
> +    install -Dm644 -t $out/etc/udev/rules.d Linux_udevrules/70-stm32vcp.rules
> +  '';

```suggestion
  installPhase = ''
    install -Dm755 -t $out/bin easypdkprog
  '' + lib.optionalString stdenv.isLinux ''
    install -Dm444 -t $out/etc/udev/rules.d Linux_udevrules/70-stm32vcp.rules
  '';
```
