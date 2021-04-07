From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3-openvino: init at 2021.2
Date: Wed, 07 Apr 2021 23:11:29 +0000
Message-ID: <116114.rc609132032@nixpkgs.nixlore.dev>
In-Reply-To: <116114.patch.2d25c6fbf2d0@nixpkgs.nixlore.dev>
References: <116114@nixpkgs.nixlore.dev> <116114.patch.2d25c6fbf2d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116114#discussion_r609132032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4821,6 +4821,11 @@ in {
>  
>    opentracing = callPackage ../development/python-modules/opentracing { };
>  
> +  openvino = disabledIf isPy27 (toPythonModule (pkgs.openvino.override {
> +    inherit (self) python cython;

```suggestion
    inherit (self) python;
```
