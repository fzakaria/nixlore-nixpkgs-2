From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.yaramod: init at 3.12.2
Date: Sat, 21 Jan 2023 18:18:24 +0000
Message-ID: <211504.rc1083319404@nixpkgs.nixlore.dev>
In-Reply-To: <211504.patch.c585e1ed0d86@nixpkgs.nixlore.dev>
References: <211504@nixpkgs.nixlore.dev> <211504.patch.c585e1ed0d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211504#discussion_r1083319404
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yaramod/default.nix b/pkgs/development/python-modules/yaramod/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "avast";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-1q+lzNtm8qko9ZAxJjkmPOQjHD5GxB6YyEz0tr+QWGk=";
> +  };
> +

```suggestion

  postPatch = ''
    rm -r deps
  '';

```
We try not to use vendored dependencies.
