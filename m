From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-python-libraries: add github fetcher
Date: Mon, 05 Oct 2020 22:59:22 +0000
Message-ID: <99635.rc499916608@nixpkgs.nixlore.dev>
In-Reply-To: <99635.rc499901053@nixpkgs.nixlore.dev>
References: <99635@nixpkgs.nixlore.dev> <99635.rc499901053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99635#discussion_r499916608
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py b/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py
> @@ -274,6 +322,9 @@ def _update_package(path, target):
>  
>      text = _replace_value('version', new_version, text)
>      text = _replace_value('sha256', new_sha256, text)
> +    if fetcher == 'fetchFromGitHub' and prefix:
> +        _replace_value('rev', f"{prefix}${{version}}", text)

came up with a better solution, just re-write `"${version}";` to be `version;` after applying the update
