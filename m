From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripts/mark-broken: improve
Date: Tue, 27 Oct 2020 09:31:03 +0000
Message-ID: <101812.rc512536294@nixpkgs.nixlore.dev>
In-Reply-To: <101812.patch.8349d5705e71@nixpkgs.nixlore.dev>
References: <101812@nixpkgs.nixlore.dev> <101812.patch.8349d5705e71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101812#discussion_r512536294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/mark-broken b/pkgs/common-updater/scripts/mark-broken
> @@ -1,86 +1,106 @@
> [...]
> +            return
> +        fi
> 
> -rm -f "$nixFile.bak"
> -rm -f "$attr.fetchlog"
> +        # broken should evaluate to true in any case now
> +        markedSuccessfully=$(nix-instantiate --eval -E "with import ./. {}; $attr.meta.broken")
> +        if [[ ! "$markedSuccessfully" == "true" ]]; then

```suggestion
        if [[ "$markedSuccessfully" != "true" ]]; then
```
