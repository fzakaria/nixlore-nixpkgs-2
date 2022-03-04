From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python39Packages.pymc3: fix
Date: Fri, 04 Mar 2022 17:36:15 +0000
Message-ID: <161947.rc819776098@nixpkgs.nixlore.dev>
In-Reply-To: <161947.patch.dd24ce20a29e@nixpkgs.nixlore.dev>
References: <161947@nixpkgs.nixlore.dev> <161947.patch.dd24ce20a29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161947#discussion_r819776098
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/theano-pymc/default.nix b/pkgs/development/python-modules/theano-pymc/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "theano-PyMC";
> +  version = "1.1.2";
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;

Looks like this is case sensitive for leading T
```suggestion
    pname = "Theano-PyMC";
    inherit version;
```

```
       > trying https://pypi.io/packages/source/t/theano-PyMC/theano-PyMC-1.1.2.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100   122  100   122    0     0   1881      0 --:--:-- --:--:-- --:--:--  1906
       > 100   282  100   282    0     0   2208      0 --:--:-- --:--:-- --:--:--  2208
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download theano-PyMC-1.1.2.tar.gz from any mirror
       For full logs, run 'nix log /nix/store/khxqpfpnqwflfkyw3fzkkyhrz8nv1a9d-theano-PyMC-1.1.2.tar.gz.drv'.
