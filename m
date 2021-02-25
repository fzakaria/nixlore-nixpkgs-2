From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] grap: init at 1.3.1
Date: Thu, 25 Feb 2021 00:29:20 +0000
Message-ID: <114129.rc582403863@nixpkgs.nixlore.dev>
In-Reply-To: <114129.patch.0823920c207b@nixpkgs.nixlore.dev>
References: <114129@nixpkgs.nixlore.dev> <114129.patch.0823920c207b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114129#discussion_r582403863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/grap/default.nix b/pkgs/tools/security/grap/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    flex
> +    python3Packages.pefile
> +    python3Packages.pyelftools
> +    python3Packages.capstone
> +    swig4
> +    bison
> +    cmake
> +  ];

```suggestion
  nativeBuildInputs = [
    bison
    cmake
    flex
    python3
  ];
  
  buildInputs = [
    boost.all
    libseccomp
    swig4
  ];
  
  strictDeps = true;
```

otherwise cross compile is broken. ``strictDeps = true;`` breaks wrapping which means the package is not done correct. I think you need to convert the package to use `buildPythonPackage` or use `wrapPythonPrograms`. I think the first option should be used.
