From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-daemon: disable tests after pytest upgrade
Date: Sun, 07 Jun 2020 15:48:18 +0000
Message-ID: <89586.rc436376362@nixpkgs.nixlore.dev>
In-Reply-To: <89586.patch.3fb287a153de@nixpkgs.nixlore.dev>
References: <89586@nixpkgs.nixlore.dev> <89586.patch.3fb287a153de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89586#discussion_r436376362
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-daemon/default.nix b/pkgs/development/python-modules/python-daemon/default.nix
> @@ -20,6 +20,10 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [ docutils lockfile ];
>  
>    checkInputs = [ pytest mock testscenarios ];
> +
> +  # Test suite is not compatible with pytest > 5.3.5
> +  doCheck = false;

```
===== 39 failed, 204 passed, 2 deselected, 2 warnings, 32 errors in 3.43s ======
```
Possible we could do better here with patching and disabling, maybe?

https://hydra.nixos.org/build/120804609
