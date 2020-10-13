From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Tue, 13 Oct 2020 11:35:03 +0000
Message-ID: <91121.rc503877994@nixpkgs.nixlore.dev>
In-Reply-To: <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.patch.34b5c5c1a408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r503877994
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -1,11 +1,314 @@
> [...]
> +  # run by the acme user.
> +  userMigrationService = {
> +    description = "Fix owner and group of all ACME certificates";
> +
> +    script = with builtins; concatStringsSep "\n" (mapAttrsToList (cert: data: ''
> +      for fixpath in /var/lib/acme/${escapeShellArg cert} /var/lib/acme/.lego/${escapeShellArg cert}; do
> +        if [ -d "$fixpath" ]; then
> +          chmod -R 750 "$fixpath"

Note that this makes regular files (e.g. `/var/lib/acme/hydra.nixos.org/fullchain.pem`) executable, which is a bit ugly.
