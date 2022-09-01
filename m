From: "shadaj" <shadaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: make it possible to use the existing backup cache for prune/check
Date: Thu, 01 Sep 2022 21:13:18 +0000
Message-ID: <188881.rc961106619@nixpkgs.nixlore.dev>
In-Reply-To: <188881.rc959727658@nixpkgs.nixlore.dev>
References: <188881@nixpkgs.nixlore.dev> <188881.rc959727658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188881#discussion_r961106619
X-GitHub-Login: shadaj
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

Hmm, I'm not sure how to go about getting this into a test. All of the `restic check` options I know of don't affect the outputs, they just are performance tuning parameters, so not sure how to test that.
