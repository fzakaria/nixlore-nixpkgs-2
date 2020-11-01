From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-esxi-hardware: refactor from python2 to python3
Date: Sun, 01 Nov 2020 04:09:55 +0000
Message-ID: <102282.rc515572717@nixpkgs.nixlore.dev>
In-Reply-To: <102282.rc515572551@nixpkgs.nixlore.dev>
References: <102282@nixpkgs.nixlore.dev> <102282.rc515572551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102282#discussion_r515572717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/plugins/esxi.nix b/pkgs/servers/monitoring/plugins/esxi.nix
> @@ -27,7 +27,7 @@ in python2Packages.buildPythonApplication rec {
>      runHook postInstall
>    '';
>  
> -  propagatedBuildInputs = with python2Packages; [ pywbem ];
> +  propagatedBuildInputs = with python3Packages; [ pywbem requests ];

Lets take this opportunity to add a simple test for that:

```
  checkPhase = ''
    $out/bin/check_esxi_hardware.py --help
  '';
```
