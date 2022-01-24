From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] napalm: init at 3.3.1
Date: Mon, 24 Jan 2022 22:54:33 +0000
Message-ID: <156094.rc791217162@nixpkgs.nixlore.dev>
In-Reply-To: <156094.patch.bae61a5785fc@nixpkgs.nixlore.dev>
References: <156094@nixpkgs.nixlore.dev> <156094.patch.bae61a5785fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156094#discussion_r791217162
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21263,6 +21263,14 @@ with pkgs;
>  
>    myserver = callPackage ../servers/http/myserver { };
>  
> +  napalm = with python3Packages; toPythonApplication (
> +    napalm.overridePythonAttrs (attrs: {
> +      propagatedBuildInputs = attrs.propagatedBuildInputs ++ [
> +        napalm-hp-procurve

A comment explaining why this was done might be nice
