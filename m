From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xpadneo: init at 0.8.1
Date: Thu, 23 Jul 2020 00:30:09 +0000
Message-ID: <92622.rc459156900@nixpkgs.nixlore.dev>
In-Reply-To: <92622.patch.db96d8840f95@nixpkgs.nixlore.dev>
References: <92622@nixpkgs.nixlore.dev> <92622.patch.db96d8840f95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92622#discussion_r459156900
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xpadneo/default.nix b/pkgs/os-specific/linux/xpadneo/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  makeFlags = [
> +    "-C"
> +    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "M=$(sourceRoot)"
> +  ];
> +
> +  buildFlags = [ "modules" ];
> +  installFlags = [ "INSTALL_MOD_PATH=$(out)" ];

```suggestion
  installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
```
