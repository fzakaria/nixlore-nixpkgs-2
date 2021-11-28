From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kuma: init at 1.4.0 (missing components)
Date: Sun, 28 Nov 2021 14:26:22 +0000
Message-ID: <145166.rc757904548@nixpkgs.nixlore.dev>
In-Reply-To: <145166.patch.c60adb947e36@nixpkgs.nixlore.dev>
References: <145166@nixpkgs.nixlore.dev> <145166.patch.c60adb947e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145166#discussion_r757904548
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26275,7 +26275,28 @@ with pkgs;
> [...]
>  
> -  kumactl = callPackage ../applications/networking/cluster/kumactl { };
> +  kuma = callPackage ../applications/networking/cluster/kuma { isFull = true; };
> +  kuma_experimental = callPackage ../applications/networking/cluster/kuma {
> +    isFull = true;
> +    enableGateway = true;
> +    pname = "kuma_experimental";
> +  };

Nit: why use underscores in this case?  Elsewhere you put dashes and those [are preferred also generally](https://nixos.org/manual/nixpkgs/stable/#sec-package-naming).
