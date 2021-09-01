From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Wed, 01 Sep 2021 08:24:42 +0000
Message-ID: <136101.rc699993641@nixpkgs.nixlore.dev>
In-Reply-To: <136101.patch.0b2d9625c20c@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev> <136101.patch.0b2d9625c20c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#discussion_r699993641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/oni2/common.nix b/pkgs/applications/editors/oni2/common.nix
> @@ -0,0 +1,265 @@
> [...]
> +
> +      # Delete esy_cmake and ninja dependencies (they are brought from Nixpkgs)
> +      # Removing them from release.esy.lock is hard because it reports corruption
> +      for d in "revery__s__esy_cmake" "ninja"
> +      do
> +          cd $NIX_BUILD_TOP/source
> +          cd $(ls | grep $d)
> +          rm -rf *

```suggestion
      for d in "revery__s__esy_cmake" "ninja"; do
        cd $NIX_BUILD_TOP/source
        cd $(ls | grep $d)
        rm -rf *
```
