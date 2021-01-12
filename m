From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-api-python-client: add missing dependency
Date: Tue, 12 Jan 2021 08:10:28 +0000
Message-ID: <109087.rc555580639@nixpkgs.nixlore.dev>
In-Reply-To: <109087.rc555575530@nixpkgs.nixlore.dev>
References: <109087@nixpkgs.nixlore.dev> <109087.rc555575530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109087#discussion_r555580639
X-GitHub-Login: gravndal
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

As in the pythonImportsCheck should be for "pkg_resources" (which is the missing import seen in https://github.com/NixOS/nixpkgs/pull/104919#issuecomment-758441324)? I suppose that would make more sense.
