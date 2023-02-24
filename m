From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update-python-libraries: Add support for fetchgit, package can deny bulk updates, and more robust hash matching
Date: Fri, 24 Feb 2023 07:21:12 +0000
Message-ID: <216135.rc1116597443@nixpkgs.nixlore.dev>
In-Reply-To: <216135.patch.b5aeb75c8299@nixpkgs.nixlore.dev>
References: <216135@nixpkgs.nixlore.dev> <216135.patch.b5aeb75c8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216135#discussion_r1116597443
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
> @@ -20,9 +21,26 @@
>  from packaging.version import Version as _Version
>  from packaging.version import InvalidVersion
>  from packaging.specifiers import SpecifierSet
> +from typing import Optional, Any
>  import collections
>  import subprocess
>  
> +BLOCKLIST = {

In the past I wanted to introduce a `passthru` attribute that indicated the updating strategy. That also gave the maintainers a way to say "Don't update my package". Not saying we should go that way, but it is an alternative.
