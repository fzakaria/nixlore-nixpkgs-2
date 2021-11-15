From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/orphans: add utility functions to find orphan packages
Date: Mon, 15 Nov 2021 14:29:32 +0000
Message-ID: <145296.rc749377275@nixpkgs.nixlore.dev>
In-Reply-To: <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev> <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296#discussion_r749377275
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/orphans.nix b/lib/orphans.nix
> @@ -0,0 +1,104 @@
> [...]
> +       listMaintainers pkgs.bar
> +       => [ ]
> +       listMaintainers {}
> +       => error: listMaintainers must receive a package
> +  */
> +  listMaintainers = p:
> +  if isDerivation p then
> +    (attrByPath [ "meta" "maintainers" ] [ ] p)

```suggestion
    p.meta.maintainers or []
```

Slightly faster as well, fwiw.
