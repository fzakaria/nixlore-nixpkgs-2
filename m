From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Tue, 14 Mar 2023 23:09:28 +0000
Message-ID: <176828.rc1136333870@nixpkgs.nixlore.dev>
In-Reply-To: <176828.patch.cccc3f8a8e2c@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev> <176828.patch.cccc3f8a8e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#discussion_r1136333870
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -594,6 +625,26 @@ in
> [...]
> +          keyFileTimeout = mkOption {
> +            default = null;
> +            example = 5;
> +            type = types.nullOr types.int;
> +            description = ''
> +              The amount of time in seconds for a keyFile to appear before
> +              timing out and trying passwords. This is required if tryEmptyPassphrase
> +              is enabled and systemd in initrd is enabled.

I don't think this description is correct. Enabling `tryEmptyPassphrase` doesn't mean that this is required.
