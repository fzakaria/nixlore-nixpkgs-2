From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update-python-libraries: Add support for fetchgit, package can deny bulk updates, and more robust hash matching
Date: Fri, 24 Feb 2023 20:29:48 +0000
Message-ID: <216135.rc1117606813@nixpkgs.nixlore.dev>
In-Reply-To: <216135.rc1116598924@nixpkgs.nixlore.dev>
References: <216135@nixpkgs.nixlore.dev> <216135.rc1116598924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216135#discussion_r1117606813
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
> @@ -67,6 +85,21 @@ def _get_values(attribute, text):
>      values = regex.findall(text)
>      return values
>  
> +
> +def get_attr_value(attr_path: str) -> Optional[Any]:
> +    try:
> +        response = subprocess.check_output([
> +            "nix",

Added.
