From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cakelisp: init at 0.1.0
Date: Fri, 25 Dec 2020 12:24:12 +0000
Message-ID: <107439.rc548865793@nixpkgs.nixlore.dev>
In-Reply-To: <107439.patch.805788f40a63@nixpkgs.nixlore.dev>
References: <107439@nixpkgs.nixlore.dev> <107439.patch.805788f40a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107439#discussion_r548865793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cakelisp/default.nix b/pkgs/development/compilers/cakelisp/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    ${stdenv.lib.optionalString stdenv.isDarwin "substituteInPlace runtime/HotReloading.cake --replace '--export-dynamic' '-export_dynamic'"}
> +    ${stdenv.lib.optionalString stdenv.isDarwin "substituteInPlace Bootstrap.cake --replace '--export-dynamic' '-export_dynamic'"}
> +
> +    substituteInPlace runtime/HotReloading.cake \
> +        --replace '"/usr/bin/g++"' '"${gcc}/bin/g++"'
> +    substituteInPlace src/ModuleManager.cpp \
> +        --replace '"/usr/bin/g++"' '"${gcc}/bin/g++"'
> +  '';

```suggestion
    substituteInPlace runtime/HotReloading.cake \
        --replace '"/usr/bin/g++"' '"${gcc}/bin/g++"'
    substituteInPlace src/ModuleManager.cpp \
        --replace '"/usr/bin/g++"' '"${gcc}/bin/g++"'
  '' + stdenv.lib.optionalString stdenv.isDarwin ''
    substituteInPlace Build.sh --replace '--export-dynamic' '-export_dynamic'
    substituteInPlace runtime/HotReloading.cake --replace '--export-dynamic' '-export_dynamic'
    substituteInPlace Bootstrap.cake --replace '--export-dynamic' '-export_dynamic'
    '';
```

Didn't test but repeating optionalString three times is a bit repetitive.
