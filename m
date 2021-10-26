From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Tue, 26 Oct 2021 19:08:19 +0000
Message-ID: <142758.rc736840767@nixpkgs.nixlore.dev>
In-Reply-To: <142758.rc735177832@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.rc735177832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r736840767
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/heisenbridge.nix b/nixos/modules/services/misc/heisenbridge.nix
> @@ -0,0 +1,185 @@
> [...]
> +            serviceConfig = rec {
> +                Type = "simple";
> +                ExecStart = lib.concatStringsSep " " (
> +                    [
> +                        bin
> +                        (if cfg.debug then "-vvv" else "-v")
> +                        "--config" registrationFile
> +                        "--listen-address" (lib.escapeShellArg cfg.address)

Can things actually go wrong when using a stronger escaping mechanism? Ref: https://github.com/NixOS/nixpkgs/blob/0699530f08290f34c532beedd66046825d9756fa/nixos/modules/services/misc/gitlab.nix#L1325 (gut feeling says "yes", but idk)
