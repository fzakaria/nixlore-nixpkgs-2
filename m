From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2-uefi-shell: init at 202202
Date: Mon, 06 Jun 2022 04:18:56 +0000
Message-ID: <176312.rc889811054@nixpkgs.nixlore.dev>
In-Reply-To: <176312.rc889732529@nixpkgs.nixlore.dev>
References: <176312@nixpkgs.nixlore.dev> <176312.rc889732529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176312#discussion_r889811054
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/edk2-uefi-shell/default.nix b/pkgs/tools/misc/edk2-uefi-shell/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  meta = {
> +    inherit (edk2.meta) license platforms;
> +    description = "UEFI Shell from Tianocore EFI development kit";
> +    homepage = "https://github.com/tianocore/tianocore.github.io/wiki/ShellPkg";
> +    maintainers = with lib.maintainers; [ LunNova ];
> +  };
> +}).overrideAttrs (finalAttrs: previousAttrs: {
> +  passthru.efi = "${finalAttrs.finalPackage}/shell.efi";

Done with placeholder for now, if I add `finalPackage` support to `edk2.mkDerivation` it'll be in a future PR.
