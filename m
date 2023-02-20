From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: remove old urbit; init at 1.20
Date: Mon, 20 Feb 2023 21:50:16 +0000
Message-ID: <216731.rc1112344735@nixpkgs.nixlore.dev>
In-Reply-To: <216731.r1306376344@nixpkgs.nixlore.dev>
References: <216731@nixpkgs.nixlore.dev> <216731.r1306376344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216731#discussion_r1112344735
X-GitHub-Login: ryantm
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

```suggestion
    version="$(curl https://bootstrap.urbit.org/vere/live/last)"
```

missing quote there. You can test the updateScript by running this in the nixpkgs root dir:

```
nix-shell maintainers/scripts/update.nix --argstr package urbit
```

Another problem I see is this script does not update all the system hashes.

I think this one for vault-bin would be a good one to copy: 
https://github.com/NixOS/nixpkgs/blob/5ab8b5ae26e6a4b781bdebdfd131c054f0b96e70/pkgs/tools/security/vault/vault-bin.nix#L52
