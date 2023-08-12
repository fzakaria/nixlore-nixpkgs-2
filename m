From: "dritter" <dritter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: autocommit updates
Date: Sat, 12 Aug 2023 21:35:56 +0000
Message-ID: <247240.rc1292504548@nixpkgs.nixlore.dev>
In-Reply-To: <247240.rc1287755066@nixpkgs.nixlore.dev>
References: <247240@nixpkgs.nixlore.dev> <247240.rc1287755066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247240#discussion_r1292504548
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/update_ides.py b/pkgs/applications/editors/jetbrains/update_ides.py
> @@ -101,6 +105,27 @@ def update_products(products):
> [...]
>  
> +if len(toVersions) == 0:
> +    # No Updates found
> +    sys.exit(0)
> +
> +if len(toVersions) == 1:
> +    commitMessage = ""
> +else:

This might happen, if there are updates for more than one Product. Right at the moment there is an update for `rider` and `phpstorm`, so `len(toVersions)` is 2.

In this case, `toVersions` looks similar to this:
![image](https://github.com/NixOS/nixpkgs/assets/1544760/a006ed7c-ebc1-43ae-bf68-f06b27c432c3)

This piece of code is to write different commit messages. In case there is exactly one product update, we'll write that as "subject" (e.g. `jetbrains.rider: 2023.1.4 -> 2023.2`). If there are more Products updated, we'll write an additional summary:
```
jetbrains: 2023.1.4 -> 2023.2 // jetbrains: <min version of updated products> -> <max version of updated products>
    
jetbrains.phpstorm: 2023.1.4 -> 2023.2
jetbrains.rider: 2023.1.4 -> 2023.2
```
This could be simplified if we drop the summary. Then we would not need that min/max calculation, and it could be just a list (string) of updated products.
