From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: 3.9.6 -> 3.9.8; init at 3.11.0a2
Date: Sun, 14 Nov 2021 23:54:37 +0000
Message-ID: <145752.rc748934659@nixpkgs.nixlore.dev>
In-Reply-To: <145752.rc748919583@nixpkgs.nixlore.dev>
References: <145752@nixpkgs.nixlore.dev> <145752.rc748919583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145752#discussion_r748934659
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
> @@ -12,6 +12,11 @@ buildPythonPackage rec {
>      sha256 = "069i9qnfanp7dn8df1vspnqb0flvsszzn22v00vj08nzlnd061yd";
>    };
> 
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "typed_ast >= 1.4.0, < 1.5.0" "typed_ast >= 1.4.0, < 2"

Nice @SuperSandro2000.

We will still need to apply this patch: https://github.com/python/mypy/pull/11531

However it should apply cleanly after update.
