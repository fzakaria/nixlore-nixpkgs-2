From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Wed, 27 Jan 2021 17:31:01 +0000
Message-ID: <110784.rc565498640@nixpkgs.nixlore.dev>
In-Reply-To: <110784.patch.95f96de78ed4@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev> <110784.patch.95f96de78ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#discussion_r565498640
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
> @@ -69,6 +69,69 @@ in
> [...]
> +        if [ -s $AUTH_KEYS ]; then
> +            # Read in key one by one, split in case Google decided
> +            # to append metadata (it does sometimes) and add to
> +            # authorized_keys if not already present.
> +            touch /root/.ssh/authorized_keys
> +            NEW_KEYS=$(${mktemp})
> +            # Yes this is a nix escape of two single quotes.
> +            while IFS=''' read -r line || [[ -n "$line" ]]; do

Please move this script into a separate file, so we don't need to mess with nix escaping, and can shellcheck the script.

From the comments above, we don't need a separate `mktemp`, and both `mktemp` and `wget` can just be discovered from `$PATH` (which can be set in the unit options).
