From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mycli: fix build with sqlparse 0.4.x
Date: Wed, 09 Dec 2020 05:00:30 +0000
Message-ID: <106334.rc539007049@nixpkgs.nixlore.dev>
In-Reply-To: <106334.patch.d3a43f3c033f@nixpkgs.nixlore.dev>
References: <106334@nixpkgs.nixlore.dev> <106334.patch.d3a43f3c033f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106334#discussion_r539007049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/mycli/default.nix b/pkgs/tools/admin/mycli/default.nix
> @@ -28,15 +29,28 @@ buildPythonApplication rec {
> [...]
> +    # TODO: remove with next release (v1.22.3 or v1.23)
> +    (fetchpatch {
> +      url = "https://github.com/dbcli/mycli/commit/17f093d7b70ab2d9f3c6eababa041bf76f029aac.patch";
> +      sha256 = "sha256-VwfbtzUtElV+ErH+NJb+3pRtSaF0yVK8gEWCvlzZNHI=";
> +      excludes = [ "changelog.md" "mycli/AUTHORS" ];
> +    })
> +  ];
> +  postPatch = ''

```suggestion
  ];

  postPatch = ''
```
