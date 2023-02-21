From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.tempest: add missing input
Date: Tue, 21 Feb 2023 15:56:50 +0000
Message-ID: <215993.rc1113262114@nixpkgs.nixlore.dev>
In-Reply-To: <215993.rc1111974029@nixpkgs.nixlore.dev>
References: <215993@nixpkgs.nixlore.dev> <215993.rc1111974029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215993#discussion_r1113262114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
> @@ -36,9 +36,13 @@ buildPythonPackage rec {
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-aEtBAE3p+HVw/macwZtKo20mSJctrsIN7idqWe6Dvtc=";
> +    hash = "sha256-aEtBAE3p+HVw/macwZtKo20mSJctrsIN7idqWe6Dvtc=";
>    };
>  
> +  nativeBuildInputs = [
> +    pbr

this is used at runtime https://github.com/openstack/tempest/blob/1569290be06e61d63061ae35a997aff0ebad68f1/tempest/version.py#L16-L18
