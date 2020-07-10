From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 14.2.10 -> 15.2.4
Date: Fri, 10 Jul 2020 08:11:41 +0000
Message-ID: <92791.rc452691860@nixpkgs.nixlore.dev>
In-Reply-To: <92791.rc452241464@nixpkgs.nixlore.dev>
References: <92791@nixpkgs.nixlore.dev> <92791.rc452241464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92791#discussion_r452691860
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -75,6 +75,26 @@ let
> [...]
> +  ceph-common = python3Packages.buildPythonPackage rec{
> +    pname = "ceph-common";
> +    inherit src version;
> +
> +    sourceRoot = "ceph-${version}/src/python-common";
> +
> +    checkInputs = [ python3Packages.pytest ];
> +    buildInputs = with python3Packages; [ pyyaml six ];

Done. Changed to propagatedBuildInputs. :)
