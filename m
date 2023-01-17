From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Tue, 17 Jan 2023 19:17:12 +0000
Message-ID: <176828.rc1072693167@nixpkgs.nixlore.dev>
In-Reply-To: <176828.rc1070669050@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev> <176828.rc1070669050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#discussion_r1072693167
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

Actually, I think that assertion is wrong too. It says "When systemd stage 1 is enabled, all luks devices must have `dev.tryEmptyPassphrase` ***AND*** a non-null `dev.keyFileTimeout`," which would mean everyone always has to set it to true and have a timeout. So `dev.tryEmptyPassphrase && dev.keyFileTimeout != null` should be changed to `dev.tryEmptyPassphrase -> dev.keyFileTimeout != null` to say "All luks devices *that* have `dev.tryEmptyPassphrase` must have a non-null `dev.keyFileTimeout`."

Anyway, my point was that `keyFileTimeout` might as well be enabled for both systemd stage 1 and scripted stage 1, and it isn't implemented for scripted stage 1 here yet. But given that it's new functionality, it is not needed.
