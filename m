From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 12 Jun 2023 11:05:52 +0000
Message-ID: <217229.rc1226483641@nixpkgs.nixlore.dev>
In-Reply-To: <217229@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1226483641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/buildZigmodPackage.nix b/pkgs/development/tools/zigmod/buildZigmodPackage.nix
> @@ -0,0 +1,78 @@
> [...]
> +      tar --owner=0 --group=0 --numeric-owner --format=gnu \
> +          --sort=name --mtime="@$SOURCE_DATE_EPOCH" \
> +          -czf $out -C ${depsDir} .
> +    '';
> +
> +    outputHash = fetchOutputHash;
> +    outputHashMode = "recursive";
> +    outputHashAlgo = "sha256";

We can't hardcore this. Either we only support Sri hashes or only set this when sha256 is given.
