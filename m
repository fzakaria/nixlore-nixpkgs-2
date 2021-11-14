From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spectral-cube: upgrade and fix build
Date: Sun, 14 Nov 2021 01:22:02 +0000
Message-ID: <145774.rc748784285@nixpkgs.nixlore.dev>
In-Reply-To: <145774.patch.2b7f7fee7b94@nixpkgs.nixlore.dev>
References: <145774@nixpkgs.nixlore.dev> <145774.patch.2b7f7fee7b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145774#discussion_r748784285
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spectral-cube/default.nix b/pkgs/development/python-modules/spectral-cube/default.nix
> @@ -15,27 +16,23 @@
> [...]
> -  nativeBuildInputs = [ astropy-helpers ];
> -  propagatedBuildInputs = [ astropy radio_beam joblib six dask ];
> +  propagatedBuildInputs = [ astropy casa-formats-io radio_beam joblib six dask ];
>    checkInputs = [ pytestCheckHook aplpy pytest-astropy ];
>  
> +  # On x86_darwin, this test fails with "Fatal Python error: Aborted"
> +  # when sandbox = true.
> +  disabledTestPaths = [

Judging by the test's name it may be using matplotlib which could try to initialize Cocoa gui, and that doesn't work in sandbox. Should be a darwin-only issue.
```suggestion
  disabledTestPaths = lib.optionals stdenv.isDarwin [
```
