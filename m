From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: fix reason for disabled test
Date: Mon, 15 Nov 2021 18:04:08 +0000
Message-ID: <145188.rc749564408@nixpkgs.nixlore.dev>
In-Reply-To: <145188.patch.13ab93c8c169@nixpkgs.nixlore.dev>
References: <145188@nixpkgs.nixlore.dev> <145188.patch.13ab93c8c169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145188#discussion_r749564408
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -64,8 +65,11 @@ stdenv.mkDerivation (rec {
> [...]
>      done
>  
> -    # intermittent failures on builders, unknown reason
> -    sed '2i echo Skipping du basic test && exit 77' -i ./tests/du/basic.sh
> +    # tests try to access user 1000 which is forbidden in sandbox
> +    sed '2i print "Skipping id uid test"; exit 77' -i ./tests/id/uid.sh
> +    sed '2i print "Skipping id zero test"; exit 77' -i ./tests/id/zero.sh
> +    sed '2i print "Skipping misc help-versiob test"; exit 77' -i ./tests/misc/help-version.sh

```suggestion
    sed '2i print "Skipping misc help-version test"; exit 77' -i ./tests/misc/help-version.sh
```
