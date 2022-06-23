From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsbackup: unstable-2020-09-30 -> unstable-2021-05-26
Date: Thu, 23 Jun 2022 19:57:58 +0000
Message-ID: <177207.rc905405597@nixpkgs.nixlore.dev>
In-Reply-To: <177207.patch.8a40b9f1e618@nixpkgs.nixlore.dev>
References: <177207@nixpkgs.nixlore.dev> <177207.patch.8a40b9f1e618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177207#discussion_r905405597
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/zfsbackup/default.nix b/pkgs/tools/backup/zfsbackup/default.nix
> @@ -1,26 +1,33 @@
> [...]
>    };
>  
> -  goDeps = ./deps.nix;
> +  vendorSha256 = "sha256-jpxp8RKDBrkBBaY89QnKYGWFI/DUURUVX8cPJ/qoLrg=";
> +
> +  ldflags = [ "-w" "-s" ];
> +
> +  # Tests requrie loading the zfs kernel module.

```suggestion
  # Tests require loading the zfs kernel module.
```
