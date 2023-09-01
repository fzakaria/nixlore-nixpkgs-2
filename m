From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: use string type for sshKey options
Date: Fri, 01 Sep 2023 19:57:22 +0000
Message-ID: <252747.rc1313458045@nixpkgs.nixlore.dev>
In-Reply-To: <252747.patch.e98fd99eb3a6@nixpkgs.nixlore.dev>
References: <252747@nixpkgs.nixlore.dev> <252747.patch.e98fd99eb3a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252747#discussion_r1313458045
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

This is a breaking change because it no longer accepts things like unquoted `./some-file.txt` without converting them with `toString`; the suggestion below should fix this:
```suggestion
      type = types.nullOr (types.either types.path types.str);
      # Prevent key from being copied to store
      apply = mapNullable toString;
```

We probably should never have accepted paths here, but we have to now for backwards compatibility.
