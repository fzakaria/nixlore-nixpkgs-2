From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.gb-io: init at 0.1.0
Date: Thu, 14 Apr 2022 21:11:42 +0000
Message-ID: <163919.rc850807693@nixpkgs.nixlore.dev>
In-Reply-To: <163919.patch.77e1ad8f3a99@nixpkgs.nixlore.dev>
References: <163919@nixpkgs.nixlore.dev> <163919.patch.77e1ad8f3a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163919#discussion_r850807693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gb-io/default.nix b/pkgs/development/python-modules/gb-io/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  sourceRoot = "source";
> +
> +  nativeBuildInputs = [ setuptools-rust ] ++ (with rustPlatform; [
> +    cargoSetupHook
> +    rust.cargo
> +    rust.rustc
> +  ]);
> +

```suggestion

  checkPhase = ''
    python -m unittest discover
  '';

  pythonImportsCheck = [ "gb_io" ];

```

see https://github.com/althonos/gb-io.py/blob/main/.github/workflows/test.yml
