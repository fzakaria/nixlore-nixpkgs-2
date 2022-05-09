From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.httpie-ntlm: init at 1.0.2
Date: Mon, 09 May 2022 13:05:55 +0000
Message-ID: <169302.rc867990886@nixpkgs.nixlore.dev>
In-Reply-To: <169302.rc867828473@nixpkgs.nixlore.dev>
References: <169302@nixpkgs.nixlore.dev> <169302.rc867828473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169302#discussion_r867990886
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpie-ntlm/default.nix b/pkgs/development/python-modules/httpie-ntlm/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, pythonAtLeast
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "httpie-ntlm";
> +  version = "1.0.2";
> +  format = "setuptools";
> +  disabled = pythonAtLeast "3.10";

Hi @SuperSandro2000, thank you for good questions. `httpie` is a python application, it is built with default python version in nixpkgs, at the moment `python39` (https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/tools/networking/httpie/default.nix)

Since `httpie` is a dependency to `httpie-ntlm` and `httpie` only exist for python39 in nixpkgs. `httpie-ntlm` will fail if trying to build in any another python version. E.g `nixpkgs-review` (https://github.com/NixOS/nixpkgs/pull/169302#issuecomment-1102463524)

This is way I proposed to use ` disabled = ! isPy39;`, to only build for python39.

You proposed to use `pythonAtLeast` or `pythonOlder`. So I used  `disabled = pythonAtLeast "3.10";` to avoid python310 og bigger. But it will allow python38 that fails to build.   

At the moment I have reverted back to ` disabled = ! isPy39;`, which I think is the cleanest solution. Do you have a proposal to a better solution?
