From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: 0.14 -> 0.15, add update-script
Date: Mon, 08 Nov 2021 12:19:40 +0000
Message-ID: <140702.rc744670660@nixpkgs.nixlore.dev>
In-Reply-To: <140702.rc727512790@nixpkgs.nixlore.dev>
References: <140702@nixpkgs.nixlore.dev> <140702.rc727512790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140702#discussion_r744670660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
> @@ -1,20 +1,26 @@
> [...]
>    doCheck = false;
>  
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = pname;
> +    };
> +  };
> +

> I don't see any other packages using nix-update in passthru.updateScript.

because it does not require any changes to the package. Just call ``nix-update vpn-slice``.

> And nix-update itself also supports figure out the latest version of packages from GitHub. I guess keeping the passthru.updateScript = nix-update-script { attrPath = pname; }; line should be okay, as it will still be useful for people who get used to using maintainers/scripts/update.nix.

Sure it is fine to keep it but it is not required to explicitly add it to any package to get updates.
