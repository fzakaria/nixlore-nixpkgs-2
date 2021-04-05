From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-compute-engine: fix incorrect usage of buildPythonApplication
Date: Mon, 05 Apr 2021 15:32:39 +0000
Message-ID: <118585.rc607154793@nixpkgs.nixlore.dev>
In-Reply-To: <118585.patch.58dfe324776f@nixpkgs.nixlore.dev>
References: <118585@nixpkgs.nixlore.dev> <118585.patch.58dfe324776f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118585#discussion_r607154793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-compute-engine/default.nix b/pkgs/tools/virtualization/google-compute-engine/default.nix
> @@ -53,7 +51,11 @@ buildPythonApplication rec {
> [...]
>    '';
>  
> -  doCheck = false;
> +  checkPhase = ''
> +    # this package has its own test suite, but they assume the ability to
> +    # access resources like /sys/class/net causing them to fail in the sandbox
> +    python -c 'import google_compute_engine'
> +  '';

```suggestion
  pythonImportsCheck = [ "import google_compute_engine" ];
```
