From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bkyml: init at 1.4.3
Date: Tue, 18 May 2021 06:27:45 +0000
Message-ID: <122958.rc634080570@nixpkgs.nixlore.dev>
In-Reply-To: <122958.patch.2be7ad54b45a@nixpkgs.nixlore.dev>
References: <122958@nixpkgs.nixlore.dev> <122958.patch.2be7ad54b45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122958#discussion_r634080570
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bkyml/default.nix b/pkgs/tools/misc/bkyml/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    substituteInPlace src/bkyml/skeleton.py --replace \
> +        "from bkyml import __version__" \
> +        "__version__ = \"${version}\""
> +  '';
> +
> +  # Don't run tests because they are broken when run within
> +  # buildPythonApplication for reasons I don't quite understand.
> +  doCheck = false;

```suggestion
  doCheck = false;
  
  pythonImportsCheck = [ "bkyml" ];
```
This can usually give a good impression if the program even works at all, if the normal tests fail
