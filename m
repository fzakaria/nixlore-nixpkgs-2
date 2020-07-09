From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 14.2.10 -> 15.2.4
Date: Thu, 09 Jul 2020 14:02:55 +0000
Message-ID: <92791.rc452241464@nixpkgs.nixlore.dev>
In-Reply-To: <92791.patch.7994b9405793@nixpkgs.nixlore.dev>
References: <92791@nixpkgs.nixlore.dev> <92791.patch.7994b9405793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92791#discussion_r452241464
X-GitHub-Login: FRidh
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

propagatedBuildInputs or nativeBuildInputs, depending on whether they are needed only during build-time of the wheel, or during runtime.
