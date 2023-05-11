From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix/update python3Packages.skyfield/assay
Date: Thu, 11 May 2023 11:17:20 +0000
Message-ID: <231267.rc1191014688@nixpkgs.nixlore.dev>
In-Reply-To: <231267.patch.75acbc190e87@nixpkgs.nixlore.dev>
References: <231267@nixpkgs.nixlore.dev> <231267.patch.75acbc190e87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231267#discussion_r1191014688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skyfield/default.nix b/pkgs/development/python-modules/skyfield/default.nix
> @@ -1,22 +1,34 @@
> [...]
> +  # https://github.com/skyfielders/python-skyfield/issues/582#issuecomment-822033858
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    sed -i 's/if IS_32_BIT/if True/' skyfield/tests/test_planetarylib.py
> +
> +    runHook postPatch
> +  '';

```suggestion
  postPatch = ''
    # Fix broken tests on "exotic" platforms.
    # https://github.com/skyfielders/python-skyfield/issues/582#issuecomment-822033858
    substituteInPlace skyfield/tests/test_planetarylib.py \
      --replace "if IS_32_BIT" "if True"
  '';
```
