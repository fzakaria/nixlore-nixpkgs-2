From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm: support TPM usecases
Date: Sun, 22 Oct 2023 13:59:20 +0000
Message-ID: <229035.rc1367911038@nixpkgs.nixlore.dev>
In-Reply-To: <229035.rc1367837362@nixpkgs.nixlore.dev>
References: <229035@nixpkgs.nixlore.dev> <229035.rc1367837362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229035#discussion_r1367911038
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -198,6 +198,30 @@ let
> [...]
> +        # connection disconnects, it stops swtpm.
> +        # When qemu stop, or if the main shell process ends, the coproc
> +        # will get signaled by virtue of the pipe between main and coproc
> +        # ending. Which in turns triggers a socat connect-disconnect to swtpm
> +        # which will stops it.
> +        coproc waitingswtpm {
> +          read || :
> +          echo "" | ${lib.getExe hostPkgs.socat} STDIO UNIX-CONNECT:"$NIX_SWTPM_DIR"/socket

(If I'm not wrong, on hydra.nixos.org, this has the potential to exercise spurious failures under heavy load…)
