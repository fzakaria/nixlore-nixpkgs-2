From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Sun, 19 Feb 2023 04:21:06 +0000
Message-ID: <176828.rc1111147057@nixpkgs.nixlore.dev>
In-Reply-To: <176828.rc1110472504@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev> <176828.rc1110472504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#discussion_r1111147057
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/initrd-luks-empty-passphrase.nix b/nixos/tests/initrd-luks-empty-passphrase.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +    specialisation.boot-luks-wrong-keyfile.configuration = {
> +      boot.initrd.luks.devices = lib.mkVMOverride {
> +        cryptroot = {
> +          device = "/dev/vdc";
> +          keyFile = "/etc/cryptroot.key";
> +          tryEmptyPassphrase = true;
> +          fallbackToPassword = !systemdStage1;

It fails if you *set it* to `true`, but if you just leave it out entirely it's fine and defaults to the right thing.
