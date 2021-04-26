From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.signedjson: fix build
Date: Mon, 26 Apr 2021 07:27:47 +0000
Message-ID: <120669.rc620037419@nixpkgs.nixlore.dev>
In-Reply-To: <120669.patch.2c4310feb323@nixpkgs.nixlore.dev>
References: <120669@nixpkgs.nixlore.dev> <120669.patch.2c4310feb323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120669#discussion_r620037419
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/signedjson/default.nix b/pkgs/development/python-modules/signedjson/default.nix
> @@ -1,24 +1,25 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0280f8zyycsmd7iy65bs438flm7m8ffs1kcxfbvhi8hbazkqc19m";
>    };
>  
> -  propagatedBuildInputs = [ canonicaljson unpaddedbase64 pynacl typing-extensions ];
> +  nativeBuildInputs = [ setuptools-scm ];
> +  propagatedBuildInputs = [ canonicaljson unpaddedbase64 pynacl typing-extensions importlib-metadata ];

`typing-extensions` would not be needed for Python 3.7 and above.

`++ lib.optionals (pythonOlder "3.7") [ typing-extensions ]:`

`importlib.metadata` was [introduced](https://docs.python.org/3/library/importlib.metadata.html) with Python 3.8

`  ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];`
