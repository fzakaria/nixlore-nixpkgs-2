From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Sun, 15 Jan 2023 19:14:20 +0000
Message-ID: <176828.rc1070669050@nixpkgs.nixlore.dev>
In-Reply-To: <176828.patch.cccc3f8a8e2c@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev> <176828.patch.cccc3f8a8e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#discussion_r1070669050
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -594,6 +625,26 @@ in
> [...]
> +            type = types.bool;
> +            description = ''
> +              If keyFile fails then try an empty passphrase first before
> +              prompting for password.
> +            '';
> +          };
> +
> +          keyFileTimeout = mkOption {

Does this option need to be implemented in scripted stage 1? Or at least given documentation saying it's only effective in systemd stage 1?
