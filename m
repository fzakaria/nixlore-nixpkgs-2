From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Fri, 05 Nov 2021 17:04:04 +0000
Message-ID: <144761.rc743835946@nixpkgs.nixlore.dev>
In-Reply-To: <144761.patch.60d8f39f1c85@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev> <144761.patch.60d8f39f1c85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#discussion_r743835946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-compute-guest-configs/default.nix b/pkgs/tools/virtualization/google-compute-guest-configs/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  preFixup = ''
> +    wrapProgram $out/bin/google_set_multiqueue \
> +        --prefix "PATH" ":" "${lib.makeBinPath [ coreutils ethtool gnugrep ]}"
> +
> +    for rules in $out/lib/udev/*.rules; do
> +      substituteInPlace "$rules" \
> +        --replace /bin/sh "${bash}/bin/sh" \

```suggestion
        --replace /bin/sh "${bash}/bin/bash" \
```
