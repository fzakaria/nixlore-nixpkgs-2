From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyobjloader: init at 1.0.6
Date: Tue, 01 Dec 2020 09:21:22 +0000
Message-ID: <105543.rc533204664@nixpkgs.nixlore.dev>
In-Reply-To: <105543.patch.6f65e5c1ca92@nixpkgs.nixlore.dev>
References: <105543@nixpkgs.nixlore.dev> <105543.patch.6f65e5c1ca92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105543#discussion_r533204664
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinyobjloader-py/default.nix b/pkgs/development/python-modules/tinyobjloader-py/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  buildInputs = [ pybind11 ];
> +
> +  # No tests included upstream
> +  doCheck = true;
> +  pythonImportsCheck = [ "tinyobjloader" ];
> +
> +  meta = with lib; {
> +    inherit (tinyobjloader) meta;

This causes this package to fail to evaluate correctly:

```
	 - key 'meta' is unrecognized; expected one of: 
	      ['available', 'badPlatforms', 'branch', 'broken', 'changelog', 'description', 'downloadPage', 'downloadURLRegexp', 'executables', 'homepage', 'hydraPlatforms', 'insecure', 'isBuildPythonPackage', 'isFcitxEngine', 'isGutenprint', 'isIbusEngine', 'knownVulnerabilities', 'license', 'longDescription', 'maintainers', 'name', 'outputsToInstall', 'platforms', 'position', 'priority', 'repositories', 'schedulingPriority', 'tag', 'tests', 'timeout', 'unfree', 'unsupported', 'updateWalker', 'version'], refusing to evaluate.
```

I think you probably meant something like

```
meta = with lib; tinyobjloader.meta // {
  ...
};
```

instead?
