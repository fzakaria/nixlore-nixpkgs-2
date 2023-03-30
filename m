From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.thinc: fix build
Date: Thu, 30 Mar 2023 02:32:30 +0000
Message-ID: <222275.rc1152667044@nixpkgs.nixlore.dev>
In-Reply-To: <222275.rc1144896623@nixpkgs.nixlore.dev>
References: <222275@nixpkgs.nixlore.dev> <222275.rc1144896623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222275#discussion_r1152667044
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
> @@ -71,6 +71,10 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
> 
> +  postPatch = ''
> +    substituteInPlace setup.cfg --replace "blis>=0.7.8,<0.8.0" "blis"

https://github.com/NixOS/nixpkgs/pull/223722
