From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: Add QEMU wrapper to preserve argv[0]
Date: Thu, 28 Oct 2021 10:22:59 +0000
Message-ID: <143060.rc738250759@nixpkgs.nixlore.dev>
In-Reply-To: <143060.patch.3011531cf955@nixpkgs.nixlore.dev>
References: <143060@nixpkgs.nixlore.dev> <143060.patch.3011531cf955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143060#discussion_r738250759
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c b/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c
> @@ -0,0 +1,67 @@
> [...]
> +#ifndef TARGET_QEMU
> +#error "Define TARGET_QEMU to be the path to the qemu-user binary (e.g., -DTARGET_QEMU=\"/full/path/to/qemu-riscv64\")"
> +#endif
> +
> +extern char **environ;
> +
> +int main(int argc, char *argv[]) {
> +	if (argc < 3) {

Use spaces instead of tabs for this file.
