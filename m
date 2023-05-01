From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-dev: init at 7.0.0
Date: Mon, 01 May 2023 21:54:30 +0000
Message-ID: <227053.rc1181922182@nixpkgs.nixlore.dev>
In-Reply-To: <227053.patch.64a9f162cfd8@nixpkgs.nixlore.dev>
References: <227053@nixpkgs.nixlore.dev> <227053.patch.64a9f162cfd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227053#discussion_r1181922182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zotero-dev/default.nix b/pkgs/applications/office/zotero-dev/default.nix
> @@ -0,0 +1,400 @@
> [...]
> +          hash = "sha256-y1nEYGbtZzsc1Hn9B/Cvom3f7+OsYgwOuWFfp5U4gjc=";
> +        };
> +        inherit version npmFlags NODE_OPTIONS meta;
> +        npmDepsHash = "sha256-rO/P7/22erxNeOpR8ph7taKyCeOEG9+U06oOfmPSa3w=";
> +
> +        postPatch = ''
> +          sed -i 's/npx gulp/#npx gulp/g' scripts/build-pdfjs
> +          sed -i 's/npm ci/#npm ci/g' scripts/build-pdfjs

```suggestion
          sed -i scripts/build-pdfjs \
            -e 's/npx gulp/#npx gulp/g' scripts/build-pdfjs \
            -e 's/npm ci/#npm ci/g' 
```
