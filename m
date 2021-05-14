From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Fri, 14 May 2021 22:21:38 +0000
Message-ID: <122322.rc632840647@nixpkgs.nixlore.dev>
In-Reply-To: <122322.patch.06e7dc2f436d@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev> <122322.patch.06e7dc2f436d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#discussion_r632840647
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/eukleides/default.nix b/pkgs/applications/science/math/eukleides/default.nix
> @@ -1,26 +1,57 @@
> [...]
> +    substituteInPlace doc/Makefile \
> +      --replace ginstall-info install-info
> +
> +    substituteInPlace Config \
> +      --replace '/usr/local' "$out" \
> +      --replace '$(SHARE_DIR)/man' "$doc/share/man" \
> +      --replace '$(SHARE_DIR)/doc' "$doc/share/doc" \
> +      --replace '$(SHARE_DIR)/info' "$doc/share/info" \

```suggestion
```
The fixup phase already moves the files to the right places – these lines are not needed. And I wrote them wrong, man and info pages should be either in `out` or respectively `man` and `info`. My bad!
