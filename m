From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-dev: init at 7.0.0
Date: Sun, 07 May 2023 15:06:18 +0000
Message-ID: <227053.rc1186869109@nixpkgs.nixlore.dev>
In-Reply-To: <227053.patch.64a9f162cfd8@nixpkgs.nixlore.dev>
References: <227053@nixpkgs.nixlore.dev> <227053.patch.64a9f162cfd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227053#discussion_r1186869109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zotero-dev/default.nix b/pkgs/applications/office/zotero-dev/default.nix
> @@ -0,0 +1,424 @@
> [...]
> +    };
> +
> +    postPatch = ''
> +      # Make the copied files writable during rsync
> +      sed -i xpi/build_xpi -Ee "/-aL/a '--chmod=Du=rwx',"
> +    '';
> +
> +    buildInputs = [ python3 rsync perl ];

```suggestion
    nativeBuildInputs = [ python3 rsync perl ];
```
