From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added support for TPM to OVMF
Date: Tue, 12 Oct 2021 21:14:51 +0000
Message-ID: <141236.rc727509618@nixpkgs.nixlore.dev>
In-Reply-To: <141236.rc726522406@nixpkgs.nixlore.dev>
References: <141236@nixpkgs.nixlore.dev> <141236.rc726522406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141236#discussion_r727509618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20914,6 +20914,7 @@ with pkgs;
>    OVMF = callPackage ../applications/virtualization/OVMF { };
>    OVMF-CSM = OVMF.override { csmSupport = true; };
>    OVMF-secureBoot = OVMF.override { secureBoot = true; };
> +  OVMF-secureBootTpm = OVMF.override { secureBoot = true; tpmSupport = true; };

> I think both adding TPM to OVMF-secureBoot or creating a new OVMFFull and removing the rest are good approaches.

I think OVMFFull would be a better idea to cut down on variants in top-level.
