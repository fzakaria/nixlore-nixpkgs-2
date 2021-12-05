From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sun, 05 Dec 2021 14:33:31 +0000
Message-ID: <142698.rc762570592@nixpkgs.nixlore.dev>
In-Reply-To: <142698.patch.11db3d404a4e@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.patch.11db3d404a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762570592
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrect/default.nix b/pkgs/development/python-modules/pyrect/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-Oy+nNTzjKhGqawoVSVlo0qdjQjyJR64ki5LAN9704gI=";
> +  };
> +
> +  checkInputs = [ tox pytest pygame ];
> +  pythonImportsCheck = [ "pyrect" ];
> +  checkPhase = ''
> +    LC_ALL="en_US.UTF-8" py.test tests
> +  '';

```suggestion
  checkInputs = [ tox pytestCheckHook pygame ];
  pythonImportsCheck = [ "pyrect" ];
  preCheck = ''
    export LC_ALL="en_US.UTF-8"
  '';
```
