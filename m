From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] pythonPackages: cleanups, test disabled if there are not tests, dependency fixes, add aliases for pytest packages with _
Date: Wed, 06 Jan 2021 00:26:04 +0000
Message-ID: <108378.rc552285856@nixpkgs.nixlore.dev>
In-Reply-To: <108378.patch.57e428016008@nixpkgs.nixlore.dev>
References: <108378@nixpkgs.nixlore.dev> <108378.patch.57e428016008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108378#discussion_r552285856
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfc3986/default.nix b/pkgs/development/python-modules/rfc3986/default.nix
> @@ -10,14 +9,14 @@ buildPythonPackage rec {
> [...]
> +  checkInputs = [ pytestCheckHook ];
>  
>    meta = with stdenv.lib; {
> +    description = "Validating URI References per RFC 3986";
>      homepage = "https://rfc3986.readthedocs.org";
>      license = licenses.asl20;
> -    description = "Validating URI References per RFC 3986";
> +    maintainer = with maintainers; [ SuperSandro2000 ];

```suggestion
    maintainers = with maintainers; [ SuperSandro2000 ];
```

```
evaluation aborted with the following error message: 'Failed to evaluate python3.7-rfc3986-1.4.0: «unknown-meta»: has an invalid meta attrset:
     - key 'maintainer' is unrecognized; expected one of: 
       ['available', 'badPlatforms', 'branch', 'broken', 'changelog', 'description', 'downloadPage', 'downloadURLRegexp', 'executables', 'homepage', 'hydraPlatforms', 'insecure', 'isBuildPythonPackage', 'isFcitxEngine', 'isGutenprint', 'isIbusEngine', 'knownVulnerabilities', 'license', 'longDescription', 'maintainers', 'name', 'outputsToInstall', 'platforms', 'position', 'priority', 'repositories', 'schedulingPriority', 'tag', 'tests', 'timeout', 'unfree', 'unsupported', 'updateWalker', 'version']'
```
