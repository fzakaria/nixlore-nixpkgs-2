From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm: support TPM usecases
Date: Sun, 22 Oct 2023 15:46:49 +0000
Message-ID: <229035.rc1367927237@nixpkgs.nixlore.dev>
In-Reply-To: <229035.patch.08f4fe20874e@nixpkgs.nixlore.dev>
References: <229035@nixpkgs.nixlore.dev> <229035.patch.08f4fe20874e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229035#discussion_r1367927237
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -204,8 +204,31 @@ let
> [...]
> +        # on exec.
> +        # If let alone, it will trigger the coprocess to read EOF when QEMU is `exec`
> +        # at the end of this script. To work around that, we will just clear
> +        # the `FD_CLOEXEC` bits as a first step.
> +        enable -f ${hostPkgs.bash}/lib/bash/fdflags fdflags
> +        # leave a dangling subprocess because the swtpm ctrl socket has
> +        # "terminate" when the last connection disconnects, it stops swtpm.
> +        # When qemu stop, or if the main shell process ends, the coproc will

When qemu /stops/
