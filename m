From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: init at 1.10.1
Date: Fri, 17 Jun 2022 09:46:17 +0000
Message-ID: <177735.rc899959193@nixpkgs.nixlore.dev>
In-Reply-To: <177735.patch.65931d629f9f@nixpkgs.nixlore.dev>
References: <177735@nixpkgs.nixlore.dev> <177735.patch.65931d629f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177735#discussion_r899959193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/baserow/default.nix b/pkgs/servers/baserow/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +    # Ignore pinned package versions from upstream for modules specificed in
> +    # the list above
> +    cp requirements/base.in requirements/base.txt
> +  '' + lib.concatMapStringsSep "\n"
> +    (e: ''
> +      sed -i requirements/base.txt -e 's/^${e}.*/${e}/'
> +    '')
> +    overrideVersions;

Just overwrite it for everything. We don't want add another chore and maintain that list.
