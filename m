From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metamorphose2: 0.9.0 -> 0.10.0 & revert drop
Date: Wed, 25 May 2022 18:50:39 +0000
Message-ID: <174560.rc882010472@nixpkgs.nixlore.dev>
In-Reply-To: <174560.patch.4a0a6218a525@nixpkgs.nixlore.dev>
References: <174560@nixpkgs.nixlore.dev> <174560.patch.4a0a6218a525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174560#discussion_r882010472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/metamorphose2/default.nix b/pkgs/applications/misc/metamorphose2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    makeWrapper ${python3}/bin/python $out/bin/metamorphose2 \
> +      --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath "$out") \
> +      --add-flags "-O $out/share/metamorphose2/metamorphose2.py -w=3"
> +  '';
> +
> +  buildInput = [ gettext python3 ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  propagatedBuildInputs = with python3Packages; [ wxPython_4_1 pillow six ];

```suggestion
  propagatedBuildInputs = with python3.pkgs; [ wxPython_4_1 pillow six ];
```
