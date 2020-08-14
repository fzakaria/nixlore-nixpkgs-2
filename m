From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk_9: init at 9.0.1
Date: Fri, 14 Aug 2020 21:38:35 +0000
Message-ID: <95450.rc470876452@nixpkgs.nixlore.dev>
In-Reply-To: <95450.rc470875535@nixpkgs.nixlore.dev>
References: <95450@nixpkgs.nixlore.dev> <95450.rc470875535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95450#discussion_r470876452
X-GitHub-Login: tfmoraes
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

No problem. So I just need to keep the `vtk_9: init at 9.0.1` and remove the other?
