From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Tue, 17 Jan 2023 16:09:35 +0000
Message-ID: <176828.rc1072406494@nixpkgs.nixlore.dev>
In-Reply-To: <176828.rc1070669050@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev> <176828.rc1070669050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#discussion_r1072406494
X-GitHub-Login: therishidesai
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

I'm not sure why this argument will need to be in scripted stage 1. We already check if systemd is enabled with the following [assertion](https://github.com/NixOS/nixpkgs/blob/dedb14591a1e54e79d7fb92f4bcf253ef7e0c1b9/nixos/modules/system/boot/luksroot.nix#L946). And this actually get's used [here](https://github.com/NixOS/nixpkgs/blob/dedb14591a1e54e79d7fb92f4bcf253ef7e0c1b9/nixos/modules/system/boot/luksroot.nix#L515)
