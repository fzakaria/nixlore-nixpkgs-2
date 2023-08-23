From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dronecan: init at 1.0.25
Date: Wed, 23 Aug 2023 14:14:32 +0000
Message-ID: <249525.rc1303089977@nixpkgs.nixlore.dev>
In-Reply-To: <249525.patch.fd1a11b1f6a6@nixpkgs.nixlore.dev>
References: <249525@nixpkgs.nixlore.dev> <249525.patch.fd1a11b1f6a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249525#discussion_r1303089977
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dronecan/default.nix b/pkgs/development/python-modules/dronecan/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    python -m unittest discover test
> +    python -m pytest
> +
> +    runHook postCheck
> +  '';

Now the unittests are checked twice. `pytestCheckHook` helps here.

```suggestion
  nativeCheckInputs = [
    pytestCheckHook
  ];
```
