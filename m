From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update-python-libraries: Add support for fetchgit, package can deny bulk updates, and more robust hash matching
Date: Sat, 25 Feb 2023 17:19:49 +0000
Message-ID: <216135.rc1117951925@nixpkgs.nixlore.dev>
In-Reply-To: <216135.rc1116597443@nixpkgs.nixlore.dev>
References: <216135@nixpkgs.nixlore.dev> <216135.rc1116597443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216135#discussion_r1117951925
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

Do we want to limit it only to our bulk updates or also r-ryantm updates? Judging from the name it seems to be the former, and I think that's generally speaking also what is desired.
