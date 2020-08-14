From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk_9: init at 9.0.1
Date: Fri, 14 Aug 2020 23:06:58 +0000
Message-ID: <95450.rc470899494@nixpkgs.nixlore.dev>
In-Reply-To: <95450.rc470875535@nixpkgs.nixlore.dev>
References: <95450@nixpkgs.nixlore.dev> <95450.rc470875535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95450#discussion_r470899494
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7482,10 +7482,10 @@ in {
> [...]
>    visitor = callPackage ../development/python-modules/visitor { };
>  
> -  vtk = toPythonModule (pkgs.vtk_7.override {
> +  vtk = disabledIf isPy27 (toPythonModule (pkgs.vtk_9.override {
>      inherit (self) python;
>      enablePython = true;
> -  });
> +  }));

once the majority of package consumers switch over, then we can bump the default
