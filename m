From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: use string type for sshKey options
Date: Fri, 01 Sep 2023 20:16:44 +0000
Message-ID: <252747.rc1313477072@nixpkgs.nixlore.dev>
In-Reply-To: <252747.rc1313458045@nixpkgs.nixlore.dev>
References: <252747@nixpkgs.nixlore.dev> <252747.rc1313458045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252747#discussion_r1313477072
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -123,9 +123,7 @@ in
>      };
>  
>      sshKey = mkOption {
> -      type = types.nullOr types.path;
> -      # Prevent key from being copied to store
> -      apply = mapNullable toString;
> +      type = types.nullOr types.str;

Now that I think about it, users really shouldn't be passing `./some-file` style paths here unless they are sure they know what they're doing, so perhaps we should break this (with a changelog entry).

If they do, it will only work if the file containing the SSH key file is located somewhere readable by the syncoid user, and that also assumes they aren't doing deploying the config remotely and they don't move or delete the file later. Additionally, it they are using flakes, the file will still be copied to the store, despite what the comment says.
