From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Wed, 09 Dec 2020 22:03:45 +0000
Message-ID: <93659.rc539682048@nixpkgs.nixlore.dev>
In-Reply-To: <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r539682048
X-GitHub-Login: rycee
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

I think this may be a dangerous suggestion since people may uncritically copy this command to their own configuration without carefully considering whether it is effective on their file system.
