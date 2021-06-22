From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-panel: init at 0.3.2
Date: Tue, 22 Jun 2021 22:22:52 +0000
Message-ID: <127163.rc656621722@nixpkgs.nixlore.dev>
In-Reply-To: <127163.rc655266804@nixpkgs.nixlore.dev>
References: <127163@nixpkgs.nixlore.dev> <127163.rc655266804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127163#discussion_r656621722
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-panel/default.nix b/pkgs/applications/misc/nwg-panel/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix XDG_DATA_DIRS : "$out/share"
> +    )
> +    makeWrapperArgs+=(
> +      "''${gappsWrapperArgs[@]}"
> +      --suffix PATH : "${lib.makeBinPath extraPackages}"

I opted to use `suffix` to pick up the packages from the user environment if they had them.
