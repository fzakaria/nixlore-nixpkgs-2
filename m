From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo-migrator: add migration from 12 to 13
Date: Wed, 25 Jan 2023 11:32:39 +0000
Message-ID: <209304.rc1086525133@nixpkgs.nixlore.dev>
In-Reply-To: <209304.rc1085905937@nixpkgs.nixlore.dev>
References: <209304@nixpkgs.nixlore.dev> <209304.rc1085905937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209304#discussion_r1086525133
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/kubo-migrator/src.nix b/pkgs/applications/networking/kubo-migrator/src.nix
> @@ -0,0 +1,42 @@
> [...]
> +      hash = "sha256-YkFtFsYueCd24WsRINq7Q5wvFjoIVAqlN9yy9y6kNrw=";
> +    })
> +    (fetchpatch {
> +      name = "fix-fs-repo-11-to-12.patch";
> +      url = "https://github.com/ipfs/fs-repo-migrations/pull/163/commits/408f58ffdf9869bcb51cd4d8d99d5aefd65df593.patch";
> +      hash = "sha256-IkRkwNVDLSU8wWmtFuxM5H0g6Jkkso/i8k5XmjMrLA8=";
> +    })
> +  ];

I have archived the patches: https://web.archive.org/web/20230125112511/https://github.com/ipfs/fs-repo-migrations/commit/c3b39a3ccd51e65e1039652235cb6930d3304a08.patch https://web.archive.org/web/20230125112541/https://github.com/ipfs/fs-repo-migrations/commit/408f58ffdf9869bcb51cd4d8d99d5aefd65df593.patch. If the source ever disappears for any reason, we can still access the patches from archive.org.
I try to avoid adding patches to Nixpkgs directly unless necessary to keep the size down. I think fetching a patch like this is perfectly acceptable in this case.
