From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/wordpress: Fix loosing theme and plugin settings on update
Date: Fri, 02 Sep 2022 14:23:46 +0000
Message-ID: <188863.rc961740007@nixpkgs.nixlore.dev>
In-Reply-To: <188863.patch.0eebb331056b@nixpkgs.nixlore.dev>
References: <188863@nixpkgs.nixlore.dev> <188863.patch.0eebb331056b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188863#discussion_r961740007
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
> @@ -18,6 +18,16 @@ stdenv.mkDerivation rec {
>      inherit (nixosTests) wordpress;
>    };
>  
> +  passthru.updateScript = writeScript "update.sh" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p common-updater-scripts jq wp4nix

```suggestion
    #!nix-shell -i bash -p common-updater-scripts jq
```

Unclear to me where wp4nix would be use in this script.
