From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libretranslate: init at 1.3.11
Date: Fri, 16 Jun 2023 11:37:05 +0000
Message-ID: <228563.rc1232133215@nixpkgs.nixlore.dev>
In-Reply-To: <228563.patch.14264600c95f@nixpkgs.nixlore.dev>
References: <228563@nixpkgs.nixlore.dev> <228563.patch.14264600c95f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228563#discussion_r1232133215
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argostranslate/default.nix b/pkgs/development/python-modules/argostranslate/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  doCheck = false; # needs network access
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  # required for import check to work
> +  # PermissionError: [Errno 13] Permission denied: '/homeless-shelter'

Likely means you need to fix up `HOME`.
