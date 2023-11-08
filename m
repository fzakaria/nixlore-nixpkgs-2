From: "danjujan" <danjujan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pineflash: init at 0.5.4
Date: Wed, 08 Nov 2023 20:38:17 +0000
Message-ID: <243312.rc1387173919@nixpkgs.nixlore.dev>
In-Reply-To: <243312.r1721227821@nixpkgs.nixlore.dev>
References: <243312@nixpkgs.nixlore.dev> <243312.r1721227821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243312#discussion_r1387173919
X-GitHub-Login: danjujan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pineflash/default.nix b/pkgs/tools/misc/pineflash/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    wayland
> +  ];
> +
> +  postPatch = ''
> +    # Linux
> +    substituteInPlace src/submodules/flash.rs \
> +      --replace .arg\(\"dfu-util\"\) .arg\(\"${dfu-util}/bin/dfu-util\"\)
> +      --replace .arg\(\"blisp\"\) .arg\(\"${blisp}/bin/blisp\"\)

```suggestion
      --replace 'dfupath = "dfu-util";' 'dfupath = "${dfu-util}/bin/dfu-util";' \
      --replace 'blisppath = "blisp";' 'blisppath = "${blisp}/bin/blisp";'
```
