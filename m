From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spdlog: use nixpkgs' fmt instead of bundled one
Date: Thu, 10 Dec 2020 15:15:19 +0000
Message-ID: <106480.c742583689@nixpkgs.nixlore.dev>
In-Reply-To: <106480@nixpkgs.nixlore.dev>
References: <106480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106480#issuecomment-742583689
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This patch fixes the `pythonPackages.qiskit*` builds. `pythonPackages.qasm2image` is broken on master.
> 
> ```
> diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
> index 57d89b55711..e5eb877b6b2 100644
> --- a/pkgs/development/python-modules/qiskit-aer/default.nix
> +++ b/pkgs/development/python-modules/qiskit-aer/default.nix
> @@ -8,6 +8,7 @@
>  , catch2
>  , cmake
>  , cython
> +, fmt
>  , muparserx
>  , ninja
>  , nlohmann_json
> @@ -47,6 +48,7 @@ buildPythonPackage rec {
>    buildInputs = [
>      blas
>      catch2
> +    fmt
>      muparserx
>      nlohmann_json
>      spdlog
> ```

@SCOTT-HAMILTON  Could just apply this patch. I have the resources to test this.
