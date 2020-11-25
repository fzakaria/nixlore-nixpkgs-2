From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: init at 20201123
Date: Wed, 25 Nov 2020 18:55:09 +0000
Message-ID: <104908.rc530583840@nixpkgs.nixlore.dev>
In-Reply-To: <104908.patch.a94fd94d5c45@nixpkgs.nixlore.dev>
References: <104908@nixpkgs.nixlore.dev> <104908.patch.a94fd94d5c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908#discussion_r530583840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mcomix3/default.nix b/pkgs/applications/graphics/mcomix3/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  # The tests seem to be broken upstream
> +  #checkInputs = [ python3Packages.pytest ];
> +  #checkPhase = ''
> +  #  HOME=$TMPDIR pytest
> +  #'';
> +  # pythonImportsCheck = [ "mcomix" ];
> +  doCheck = false;

```suggestion
  # The tests seem to be broken upstream
  doCheck = false;

  checkInputs = [ python3Packages.pytest ];

  checkPhase = ''
    HOME=$TMPDIR pytest
  '';

  pythonImportsCheck = [ "mcomix" ];
```
