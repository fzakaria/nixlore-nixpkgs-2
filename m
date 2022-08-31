From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: make it possible to use the existing backup cache for prune/check
Date: Wed, 31 Aug 2022 15:27:02 +0000
Message-ID: <188881.rc959727658@nixpkgs.nixlore.dev>
In-Reply-To: <188881.patch.dd34f474ed6c@nixpkgs.nixlore.dev>
References: <188881@nixpkgs.nixlore.dev> <188881.patch.dd34f474ed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188881#discussion_r959727658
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

Please add this to the tests so we make sure it is being used as expected.
