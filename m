From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-api-python-client: add missing dependency
Date: Tue, 12 Jan 2021 07:59:40 +0000
Message-ID: <109087.rc555575530@nixpkgs.nixlore.dev>
In-Reply-To: <109087.patch.0a72c763b61c@nixpkgs.nixlore.dev>
References: <109087@nixpkgs.nixlore.dev> <109087.patch.0a72c763b61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109087#discussion_r555575530
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-api-python-client/default.nix b/pkgs/development/python-modules/google-api-python-client/default.nix
> @@ -16,7 +16,11 @@ buildPythonPackage rec {
> [...]
>    propagatedBuildInputs = [
>      google-auth google-auth-httplib2 google-api-core
> -    httplib2 six uritemplate oauth2client
> +    httplib2 six uritemplate oauth2client setuptools
> +  ];
> +
> +  pythonImportsCheck = [
> +    "setuptools"

this should be trying to import the package, as there may be other packages missing
