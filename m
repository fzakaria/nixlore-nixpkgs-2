From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add extraUpFlags option
Date: Thu, 27 Jul 2023 22:45:10 +0000
Message-ID: <245570.rc1276892840@nixpkgs.nixlore.dev>
In-Reply-To: <245570.patch.2dbda3314fb7@nixpkgs.nixlore.dev>
References: <245570@nixpkgs.nixlore.dev> <245570.patch.2dbda3314fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245570#discussion_r1276892840
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -58,6 +58,13 @@ in {
>          A file containing the auth key.
>        '';
>      };
> +
> +    extraUpFlags = mkOption {
> +      description = lib.mdDoc "Extra flags to pass to {command}`tailscale up`.";
> +      type = types.separatedString " ";

please make this a `listOf str` and then use `escapeShellArgs` to turn it into one unified string.
