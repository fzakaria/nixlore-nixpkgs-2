From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: 4.2.2 -> 5.1.2
Date: Wed, 04 Jan 2023 18:12:24 +0000
Message-ID: <180653.rc1061760080@nixpkgs.nixlore.dev>
In-Reply-To: <180653.patch.6baa1be94215@nixpkgs.nixlore.dev>
References: <180653@nixpkgs.nixlore.dev> <180653.patch.6baa1be94215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180653#discussion_r1061760080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/zeek/broker/default.nix b/pkgs/applications/networking/ids/zeek/broker/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ openssl python3.pkgs.pybind11 ];
> +  propagatedBuildInputs = [ caf' ];
> +
> +  cmakeFlags = [
> +    "-DCAF_ROOT=${caf'}"
> +    "-DENABLE_STATIC_ONLY:BOOL=${if isStatic then "ON" else "OFF"}"
> +    "-DPY_MOD_INSTALL_DIR=${placeholder "py"}/lib/${python3.libPrefix}/site-packages"

```suggestion
    "-DPY_MOD_INSTALL_DIR=${placeholder "py"}/${python3.sitePackages}/"
```
