From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gphotos-sync: init at 2.14.2
Date: Fri, 26 Mar 2021 16:59:47 +0000
Message-ID: <116570.rc602452927@nixpkgs.nixlore.dev>
In-Reply-To: <116570.r622359142@nixpkgs.nixlore.dev>
References: <116570@nixpkgs.nixlore.dev> <116570.r622359142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116570#discussion_r602452927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plum_py/default.nix b/pkgs/development/python-modules/plum_py/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  patchPhase = ''
> +    substituteInPlace src/plum/int/flag/_flag.py \
> +      --replace 'if sys.version_info < (3, 7):' 'if True:'
> +  '';
> +
> +  checkInputs = [ pytest baseline ];
> +  checkPhase = "pytest tests";

```suggestion
  checkInputs = [ pytestCheckHook baseline ];
```
