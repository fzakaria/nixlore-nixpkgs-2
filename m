From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eclipses: 2023-03 -> 2023-06
Date: Tue, 15 Aug 2023 21:39:54 +0000
Message-ID: <246202.rc1295143546@nixpkgs.nixlore.dev>
In-Reply-To: <246202.patch.9f7801869fa8@nixpkgs.nixlore.dev>
References: <246202@nixpkgs.nixlore.dev> <246202.patch.9f7801869fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246202#discussion_r1295143546
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/update.sh b/pkgs/applications/editors/eclipse/update.sh
> @@ -0,0 +1,76 @@
> [...]
> +buildmonth=$(dlquery '."@href" | split("/") | .[] | select(. | startswith("R")) | split("-") | .[2] | .[4:6]')
> +builddaytime=$(dlquery '."@href" | split("/") | .[] | select(. | startswith("R")) | split("-") | .[2] | .[6:12]')
> +timestamp="${year}${buildmonth}${builddaytime}";
> +
> +# cleanup
> +
> +rm eclipse-dl.html;
> +

This is not necessary with the `trap` above.

```suggestion
```
