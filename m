From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: use string type for sshKey options
Date: Mon, 11 Sep 2023 09:59:26 +0000
Message-ID: <252747.rc1321302393@nixpkgs.nixlore.dev>
In-Reply-To: <252747.rc1313458045@nixpkgs.nixlore.dev>
References: <252747@nixpkgs.nixlore.dev> <252747.rc1313458045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252747#discussion_r1321302393
X-GitHub-Login: datafoo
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

> This is a breaking change because it no longer accepts things like unquoted `./some-file.txt` without converting them with `toString`

Good catch, I have reworked slightly different than your suggestion.
