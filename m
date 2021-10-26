From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Tue, 26 Oct 2021 20:15:36 +0000
Message-ID: <142758.rc736885308@nixpkgs.nixlore.dev>
In-Reply-To: <142758.rc735177832@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.rc735177832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r736885308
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

yes, because shell strings can span multiple lines and systemd strings cannot (without escaping newlines in some way). escapeShellArg will leave a \n control character in the string unchanged while toJSON escapes it, and systemd requires it to be escaped.
