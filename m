From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vyper: init at 0.2.8
Date: Tue, 29 Dec 2020 18:47:54 +0000
Message-ID: <104758.rc549810308@nixpkgs.nixlore.dev>
In-Reply-To: <104758.patch.86df2a78a34d@nixpkgs.nixlore.dev>
References: <104758@nixpkgs.nixlore.dev> <104758.patch.86df2a78a34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104758#discussion_r549810308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vyper/default.nix b/pkgs/development/compilers/vyper/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    sha256 = "0d9fv630ayd1989qnklldh08vksa2lf0r06lm914qy5r5cvbl1v2";
> +  };
> +
> +  nativeBuildInputs = [ git ];
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace 'asttokens==' 'asttokens>='
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace setup.py \
      --replace 'asttokens==' 'asttokens>='
  '';

  nativeBuildInputs = [ git pytestrunner ];
```
