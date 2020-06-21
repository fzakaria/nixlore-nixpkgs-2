From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tornado: 5.1 -> 6.0.4
Date: Sun, 21 Jun 2020 01:47:36 +0000
Message-ID: <91201.rc443173349@nixpkgs.nixlore.dev>
In-Reply-To: <91201.patch.f3f1d0d92ccf@nixpkgs.nixlore.dev>
References: <91201@nixpkgs.nixlore.dev> <91201.patch.f3f1d0d92ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91201#discussion_r443173349
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
> @@ -28,9 +28,7 @@ buildPythonPackage rec {
>    pname = "tornado";
>    inherit version;
>  
> -  propagatedBuildInputs = [ backports_abc  certifi singledispatch ]
> -    ++ lib.optional (pythonOlder "3.5") backports_ssl_match_hostname
> -    ++ lib.optional (pythonOlder "3.2") futures;
> +  propagatedBuildInputs = lib.optionals isPy27 [ backports_abc certifi singledispatch backports_ssl_match_hostname futures ];

please format
```suggestion
  propagatedBuildInputs = lib.optionals isPy27 [
    backports_abc
    certifi
    singledispatch
    backports_ssl_match_hostname
    futures
  ];
```
