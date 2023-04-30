From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm: support TPM usecases
Date: Sun, 30 Apr 2023 03:53:55 +0000
Message-ID: <229035.rc1181159747@nixpkgs.nixlore.dev>
In-Reply-To: <229035.patch.08f4fe20874e@nixpkgs.nixlore.dev>
References: <229035@nixpkgs.nixlore.dev> <229035.patch.08f4fe20874e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229035#discussion_r1181159747
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -796,6 +796,42 @@ in
>        };
>      };
>  
> +    virtualisation.tpm = {

Seems odd to have this in `qemu-vm.nix` when it requires the test driver. Either `test-instrumentation.nix` or an implementation that isn't dependent on the driver seems preferable (with the latter seeming fairly impractical).
