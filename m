From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kresd: runtime fixes
Date: Sun, 16 Aug 2020 11:23:57 +0000
Message-ID: <95222.rc471100712@nixpkgs.nixlore.dev>
In-Reply-To: <95222.patch.68366adf3c30@nixpkgs.nixlore.dev>
References: <95222@nixpkgs.nixlore.dev> <95222.patch.68366adf3c30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95222#discussion_r471100712
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
> @@ -129,12 +129,18 @@ in {
> [...]
> +      RuntimeDirectory = "knot-resolver";
> +      RuntimeDirectoryMode = "0750";
> +      # Ensure /var/lib/knot-resolver exists
> +      StateDirectory = "knot-resolver";
> +      StateDirectoryMode = "0750";
>        # Ensure correct ownership in case UID or GID changes.
>        CacheDirectory = "knot-resolver";
>        CacheDirectoryMode = "0750";

These permissions should all be 0770 (to be consistent with what's in the tmpfiles file)
