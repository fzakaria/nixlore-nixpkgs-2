From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added support for TPM to OVMF
Date: Mon, 11 Oct 2021 19:58:59 +0000
Message-ID: <141236.rc726535290@nixpkgs.nixlore.dev>
In-Reply-To: <141236.rc726522406@nixpkgs.nixlore.dev>
References: <141236@nixpkgs.nixlore.dev> <141236.rc726522406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141236#discussion_r726535290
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

I tried to test running my VM that is using `OVMF.override { secureBoot = true; }` and changing it to `OVMF.override { csmSupport = true; secureBoot = true; tpmSupport = true; httpSupport = true; }`  (that would be a `OVMFFull`), and well, it resulted in a black-screen on my VM.

However, testing `OVMF-secureBootTpm` after the rebase (it worked before) also resulted in a black screen now, while before I tested and it worked. So maybe the problem here is just the bump of the OVMF, and cleaning the `vm_VARS` should be fine.

WDYT @SuperSandro2000 ? I think both adding TPM to `OVMF-secureBoot` or creating a new `OVMFFull` and removing the rest are good approaches.
