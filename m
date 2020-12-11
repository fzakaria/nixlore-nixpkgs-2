From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Fri, 11 Dec 2020 00:03:39 +0000
Message-ID: <93659.rc540591265@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc539682048@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc539682048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r540591265
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/gnupg.nix b/nixos/modules/security/gnupg.nix
> @@ -0,0 +1,270 @@
> [...]
> +            Typically the web server and other servers using secrets
> +            need to be reloaded.
> +          '';
> +        };
> +        postStop = lib.mkOption {
> +          type = types.lines;
> +          default = "";
> +          example = ''shred -u "$secret_file"'';

Thanks. I've moved the `postStart` and `postStop` options into `systemdConfig` which is also useful to set ` before`, `wantedBy` or `requiredBy` directly when configuring the secret instead of using `systemd.services.foo.after = [ secrets."path/to/secret".service ];`
