From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update-python-libraries: Add support for fetchgit, package can deny bulk updates, and more robust hash matching
Date: Fri, 24 Feb 2023 07:23:22 +0000
Message-ID: <216135.rc1116598924@nixpkgs.nixlore.dev>
In-Reply-To: <216135.patch.b5aeb75c8299@nixpkgs.nixlore.dev>
References: <216135@nixpkgs.nixlore.dev> <216135.patch.b5aeb75c8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216135#discussion_r1116598924
X-GitHub-Login: FRidh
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

Maybe enable the experimental feature like is done further down below.
