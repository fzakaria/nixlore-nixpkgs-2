From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/make-disk-image.nix: support content mode and ownership
Date: Thu, 03 Dec 2020 17:15:53 +0000
Message-ID: <104292.rc535427961@nixpkgs.nixlore.dev>
In-Reply-To: <104292.patch.6f21ae7a626c@nixpkgs.nixlore.dev>
References: <104292@nixpkgs.nixlore.dev> <104292.patch.6f21ae7a626c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104292#discussion_r535427961
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -174,22 +178,31 @@ let format' = format; in let
> [...]
> 
> +      if [ -n "$mode" ]; then
> +        rsync_chmod_flags="--chmod=$mode"
> +      fi
> +      # Unfortunately cptofs only supports modes, not ownership, so can't use
> +      # rsync's --chown option. Instead, we change the ownerships in the
> +      # VM script with chown.
> +      rsync_flags="-a --no-o --no-g $rsync_chmod_flags"

Hmm… I think there's a problem here, because you don't reset `rsync_chmod_flags` to `""` between two loop runs.
