From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Sun, 07 Mar 2021 14:48:22 +0000
Message-ID: <114881.rc589040883@nixpkgs.nixlore.dev>
In-Reply-To: <114881.patch.d508147edc60@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev> <114881.patch.d508147edc60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#discussion_r589040883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
> @@ -1,34 +1,47 @@
> [...]
> -    for i in doc/*/Makefile*; do
> +    for i in doc/*/Makefile* micropython*/xcas/Makefile*; do
>        substituteInPlace "$i" --replace "/bin/cp" "cp";
>      done;
> +  '' +
> +  # workaround for 1.6.0-47, should not be necessary in future versions
> +  lib.optionalString (!enableMicroPy) ''
> +    sed -i -e 's/micropython-[0-9.]* //' Makefile*

Please use substituteInPlace instead.
