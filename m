From: "matthew-levan" <matthew-levan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: remove old urbit; init at 1.20
Date: Tue, 21 Feb 2023 00:43:35 +0000
Message-ID: <216731.rc1112412520@nixpkgs.nixlore.dev>
In-Reply-To: <216731.rc1112344735@nixpkgs.nixlore.dev>
References: <216731@nixpkgs.nixlore.dev> <216731.rc1112344735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216731#discussion_r1112412520
X-GitHub-Login: matthew-levan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vere/default.nix b/pkgs/misc/vere/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  passthru.updateScript = writeScript "update-urbit" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p curl common-updater-scripts
> +
> +    set -eu -o pipefail
> +
> +    version="$(curl https://bootstrap.urbit.org/vere/live/last)

Thanks again-- how's this look? I tested the update script, works on my machine (and it should on yours too, thanks to `nix` :).
