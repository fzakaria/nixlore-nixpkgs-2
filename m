From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Mon, 25 Oct 2021 21:57:05 +0000
Message-ID: <142758.rc735996320@nixpkgs.nixlore.dev>
In-Reply-To: <142758.rc735177832@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.rc735177832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r735996320
X-GitHub-Login: pennae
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

not opposed, but also not sure how useful it'd be. :thinking: might be worth an attempt.
