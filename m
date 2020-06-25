From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.gdown: init at 3.11.1
Date: Thu, 25 Jun 2020 17:46:34 +0000
Message-ID: <91462.rc445731886@nixpkgs.nixlore.dev>
In-Reply-To: <91462.patch.ad2d8de6586d@nixpkgs.nixlore.dev>
References: <91462@nixpkgs.nixlore.dev> <91462.patch.ad2d8de6586d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91462#discussion_r445731886
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gdown/default.nix b/pkgs/development/python-modules/gdown/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  propagatedBuildInputs = [ filelock requests tqdm setuptools ];
> +
> +  doCheck = false;
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/gdown --help > /dev/null
> +  '';

buildPythonApplication's checkPhase maps to installCheckPhase on derviation, and checkPhase = true; is default for python packages
```suggestion
  checkPhase = ''
    $out/bin/gdown --help > /dev/null
  '';
```
