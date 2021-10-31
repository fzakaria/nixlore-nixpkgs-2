From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Sun, 31 Oct 2021 10:07:43 +0000
Message-ID: <142153.rc739787542@nixpkgs.nixlore.dev>
In-Reply-To: <142153.patch.4f163ad30795@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev> <142153.patch.4f163ad30795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#discussion_r739787542
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mujson/default.nix b/pkgs/development/python-modules/mujson/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  # https://github.com/mattgiles/mujson/issues/8
> +  postPatch = ''
> +    substituteInPlace setup.cfg \
> +      --replace "license_file = LICENSE" ""
> +  '';
> +
> +  # No tests
> +  doCheck = false;

Might be worth adding an import check then:
```suggestion
  doCheck = false;
  pythonImportsCheck = [ "mujson" ];
```
