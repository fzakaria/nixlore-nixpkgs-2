From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Sun, 04 Sep 2022 16:12:49 +0000
Message-ID: <184511.rc962337848@nixpkgs.nixlore.dev>
In-Reply-To: <184511.patch.33dc705bd578@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev> <184511.patch.33dc705bd578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#discussion_r962337848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,223 @@
> [...]
> +      # Hard-code the script path to be our $out directory. The alternative would be to add
> +      # coreutils to the closure and use realpath like the upstream script does.
> +      substituteInPlace playwright.sh --replace \
> +        'SCRIPT_PATH="$(cd "$(dirname "$0")" ; pwd -P)"' \
> +        "SCRIPT_PATH=$out"
> +
> +      patchShebangs playwright.sh
> +      patchShebangs package/bin/*.sh

```suggestion
      patchShebangs playwright.sh package/bin/*.sh
```
