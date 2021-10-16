From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added support for TPM to OVMF
Date: Sat, 16 Oct 2021 04:35:18 +0000
Message-ID: <141236.rc730209610@nixpkgs.nixlore.dev>
In-Reply-To: <141236.rc726522406@nixpkgs.nixlore.dev>
References: <141236@nixpkgs.nixlore.dev> <141236.rc726522406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141236#discussion_r730209610
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20914,6 +20914,7 @@ with pkgs;
>    OVMF = callPackage ../applications/virtualization/OVMF { };
>    OVMF-CSM = OVMF.override { csmSupport = true; };
>    OVMF-secureBoot = OVMF.override { secureBoot = true; };
> +  OVMF-secureBootTpm = OVMF.override { secureBoot = true; tpmSupport = true; };

You need to add an alias on `pkgs/top-level/aliases.nix`. Something like this should do:

```
OVMF-CSM = throw "OVMF-CSM has been removed in favor of OVMFFull"; # added 2021-10-11
OVMF-secureBoot = throw "OVMF-secureBoot has been removed in favor of OVMFFull"; # added 2021-10-11
```
