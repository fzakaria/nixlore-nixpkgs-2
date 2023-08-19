From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python310Packages.paddlepaddle: init at 2.5.0
Date: Sat, 19 Aug 2023 13:45:07 +0000
Message-ID: <250115.rc1299188378@nixpkgs.nixlore.dev>
In-Reply-To: <250115.patch.b76661ef5d1d@nixpkgs.nixlore.dev>
References: <250115@nixpkgs.nixlore.dev> <250115.patch.b76661ef5d1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250115#discussion_r1299188378
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  version = "2.5.0";
> +  format = "wheel";
> +  pyShortVersion = "cp${builtins.replaceStrings ["."] [""] python.pythonVersion}";
> +  allHashAndPlatform = import ./binary-hashes.nix;
> +  hash = allHashAndPlatform."${stdenv.system}"."${if cudaSupport then "gpu" else "cpu"}"."${pyShortVersion}";
> +  platform = allHashAndPlatform."${stdenv.system}".platform;
> +  src = fetchPypi ({
> +    inherit pname version format hash platform;

```suggestion
    inherit version format hash platform;
    pname = builtins.replaceStrings [ "-" ] [ "_" ] pname;
```
`❯ NIXPKGS_ALLOW_INSECURE=1 nix-build -I nixpkgs=. -E 'with (import <nixpkgs>{}); `
```
these 2 derivations will be built:
  /nix/store/4z47xwvsrjs1rk2g8sb7kkllj9vc97k3-paddlepaddle-gpu-2.5.0-cp310-cp310-manylinux1_x86_64.whl.drv
  /nix/store/1j76p9f22124576hdyvcpg0wapzy6fda-python3.10-paddlepaddle-gpu-2.5.0.drv
building '/nix/store/4z47xwvsrjs1rk2g8sb7kkllj9vc97k3-paddlepaddle-gpu-2.5.0-cp310-cp310-manylinux1_x86_64.whl.drv'...

trying https://files.pythonhosted.org/packages/cp310/p/paddlepaddle-gpu/paddlepaddle-gpu-2.5.0-cp310-cp310-manylinux1_x86_64.whl
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download paddlepaddle-gpu-2.5.0-cp310-cp310-manylinux1_x86_64.whl from any mirror
error: builder for '/nix/store/4z47xwvsrjs1rk2g8sb7kkllj9vc97k3-paddlepaddle-gpu-2.5.0-cp310-cp310-manylinux1_x86_64.whl.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://files.pythonhosted.org/packages/cp310/p/paddlepaddle-gpu/paddlepaddle-gpu-2.5.0-cp310-cp310-manylinux1_x86_64.whl
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download paddlepaddle-gpu-2.5.0-cp310-cp310-manylinux1_x86_64.whl from any mirror
       For full logs, run 'nix-store -l /nix/store/4z47xwvsrjs1rk2g8sb7kkllj9vc97k3-paddlepaddle-gpu-2.5.0-cp310-cp310-manylinux1_x86_64.whl.drv'.
error: 1 dependencies of derivation '/nix/store/1j76p9f22124576hdyvcpg0wapzy6fda-python3.10-paddlepaddle-gpu-2.5.0.drv' failed to build
```
