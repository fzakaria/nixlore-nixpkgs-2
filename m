From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imantics: init at 0.1.12
Date: Wed, 25 Nov 2020 06:34:19 +0000
Message-ID: <102442.rc530135951@nixpkgs.nixlore.dev>
In-Reply-To: <102442.patch.daff28982072@nixpkgs.nixlore.dev>
References: <102442@nixpkgs.nixlore.dev> <102442.patch.daff28982072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102442#discussion_r530135951
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imantics/default.nix b/pkgs/development/python-modules/imantics/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "'opencv-python>=3'," ""
> +  '';
> +
> +  # failing on NixOS
> +  doCheck = False;

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
