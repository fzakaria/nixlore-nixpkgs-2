From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/orphans: add utility functions to find orphan packages
Date: Mon, 15 Nov 2021 14:27:51 +0000
Message-ID: <145296.rc749375753@nixpkgs.nixlore.dev>
In-Reply-To: <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev> <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296#discussion_r749375753
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/orphans.nix b/lib/orphans.nix
> @@ -0,0 +1,104 @@
> [...]
> +       => 1
> +       maintainersLength pkgs.bar
> +       => 0
> +       maintainersLength {}
> +       => error: listMaintainers must receive a package
> +  */
> +  maintainersLength = p:
> +    length (listMaintainers p);

This doesn't seem like useful function. Please move it into the `let` before `rec`, so we don't have to worry about any call sites.
See also https://wiki.haskell.org/Fairbairn_threshold

EDIT: remove and compare `listMaintainers` result to empty list `[]` in the function below; move the function below to the let.

EDIT EDIT: `hasMaintainer` is unused; remove it.
