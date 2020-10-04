From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-miio: fix build
Date: Sun, 04 Oct 2020 22:28:40 +0000
Message-ID: <99585.rc499295569@nixpkgs.nixlore.dev>
In-Reply-To: <99585.patch.fbb0517aa3d2@nixpkgs.nixlore.dev>
References: <99585@nixpkgs.nixlore.dev> <99585.patch.fbb0517aa3d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99585#discussion_r499295569
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-miio/default.nix b/pkgs/development/python-modules/python-miio/default.nix
> @@ -22,10 +24,20 @@ buildPythonPackage rec {
> [...]
> +  '';
> +
>    checkInputs = [ pytest ];
> -  propagatedBuildInputs = [ appdirs click construct cryptography zeroconf attrs pytz tqdm netifaces ];
> +  propagatedBuildInputs = [ appdirs click construct cryptography zeroconf attrs pytz tqdm netifaces croniter importlib-metadata ];
> 
>    checkPhase = ''
> +    # tests/test_device.py appears to be broken

comments within code blocks can cause rebuilds if changed, preference to have them as nix comments
```suggestion
  # tests/test_device.py appears to be broken
  checkPhase = ''
```
