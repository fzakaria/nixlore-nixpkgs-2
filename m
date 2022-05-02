From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: reduce closure size
Date: Mon, 02 May 2022 22:16:28 +0000
Message-ID: <170460.rc863229261@nixpkgs.nixlore.dev>
In-Reply-To: <170460@nixpkgs.nixlore.dev>
References: <170460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170460#discussion_r863229261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix b/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
> @@ -1,14 +1,17 @@
> [...]
> -    ];
> +  imports = [
> +    ../../profiles/minimal.nix
> +    ./installation-cd-base.nix
> +  ];
>  
> -  isoImage.edition = "minimal";
> +  documentation.man.enable = lib.mkForce true;

```suggestion
  documentation.man.enable = lib.mkDefault true;
```
