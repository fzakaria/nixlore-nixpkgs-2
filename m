From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: fix mishandling of empty package list
Date: Tue, 19 Apr 2022 19:15:48 +0000
Message-ID: <169316.rc853405859@nixpkgs.nixlore.dev>
In-Reply-To: <169316.patch.0f316e555356@nixpkgs.nixlore.dev>
References: <169316@nixpkgs.nixlore.dev> <169316.patch.0f316e555356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169316#discussion_r853405859
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
> @@ -196,12 +197,18 @@ runCommand
>      # Wrap emacs and friends so they find our site-start.el before the original.
>      for prog in $emacs/bin/*; do # */
>        local progname=$(basename "$prog")
> +      local autoloadExpression=""
>        rm -f "$out/bin/$progname"
> +      if [[ $progname == emacs ]]; then

```suggestion
      if [[ "$progname" == "emacs" ]]; then
```

Sorry I had edited my earlier comment but guess you didn't see the latest edit. Not a sh/bash expert but I think this is more correct (and it's what I tested).
