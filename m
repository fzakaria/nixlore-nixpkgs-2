From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update-python-libraries: Add support for fetchgit, package can deny bulk updates, and more robust hash matching
Date: Sat, 25 Feb 2023 18:06:51 +0000
Message-ID: <216135.rc1117957221@nixpkgs.nixlore.dev>
In-Reply-To: <216135.rc1116597443@nixpkgs.nixlore.dev>
References: <216135@nixpkgs.nixlore.dev> <216135.rc1116597443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216135#discussion_r1117957221
X-GitHub-Login: mweinelt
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

I think allowing updates through r-ryantm is fine, since they go through a dedicated review. Not our business really.
