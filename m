From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: make it possible to use the existing backup cache for prune/check
Date: Mon, 05 Sep 2022 20:09:39 +0000
Message-ID: <188881.rc963112191@nixpkgs.nixlore.dev>
In-Reply-To: <188881.rc959727658@nixpkgs.nixlore.dev>
References: <188881@nixpkgs.nixlore.dev> <188881.rc959727658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188881#discussion_r963112191
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -196,6 +196,17 @@ in
> [...]
> +        checkOpts = mkOption {
> +          type = types.listOf types.str;
> +          default = [ ];
> +          description = ''
> +            A list of options for 'restic check'.
> +          '';
> +          example = [
> +            "--with-cache"

Couldn't you replace the binary of `restic` so it prints the command line?
