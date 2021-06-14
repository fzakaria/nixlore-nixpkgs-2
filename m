From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gurobi: 8.1.0 -> 9.1.2
Date: Mon, 14 Jun 2021 14:58:30 +0000
Message-ID: <120525.rc651026743@nixpkgs.nixlore.dev>
In-Reply-To: <120525.patch.78cc1216bf1c@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev> <120525.patch.78cc1216bf1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525#discussion_r651026743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gurobipy/linux.nix b/pkgs/development/python-modules/gurobipy/linux.nix
> @@ -1,21 +1,15 @@
> [...]
> +  patches = [ ./no-clever-setup.patch ];
> +  postInstall = "mv lib/libgurobi*.so* $out/lib";
> +  postFixup =
> +    ''
> +      patchelf --set-rpath $out/lib \
> +        $out/lib/${python.libPrefix}/site-packages/gurobipy/gurobipy.so
> +    '';
> +}

```suggestion
buildPythonPackage {
  pname = "gurobipy";
  version = "9.1.2";

  src = gurobi.src;

  setSourceRoot = "sourceRoot=$(echo gurobi*/*64)";

  patches = [ ./no-clever-setup.patch ];

  postInstall = ''
    mv lib/libgurobi*.so* $out/lib
  '';

  postFixup = ''
    patchelf --set-rpath $out/lib \
      $out/lib/${python.libPrefix}/site-packages/gurobipy/gurobipy.so
  '';
  
  meta = ...
}
```
