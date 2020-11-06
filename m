From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Fri, 06 Nov 2020 21:23:50 +0000
Message-ID: <98915.rc519012005@nixpkgs.nixlore.dev>
In-Reply-To: <98915.rc500086460@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev> <98915.rc500086460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#discussion_r519012005
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -52,6 +54,9 @@ buildPythonPackage rec {
>      py.test --disable-pytest-warnings tests
>    '';
>  
> +  # False positive due to both build and host cffi on PYTHONPATH
> +  dontUsePythonCatchConflicts = true;

I guess we should make an exception for host and build versions of the same package, but I'm not sure how to implement that. The current hook uses `pkg_resources`, and the `pkg_resources.Distribution` object has a `platform` attribute which seems like it is supposed to do what we want:

> A string representing the platform the distribution is intended for, or None if the distribution is “pure Python” and therefore cross-platform.

This attribute is determined by parsing the name of the `.dist-info` directory, and unfortunately all the packages I have checked don't have a platform string.
