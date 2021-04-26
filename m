From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.signedjson: fix build
Date: Mon, 26 Apr 2021 00:24:01 +0000
Message-ID: <120669.rc619905975@nixpkgs.nixlore.dev>
In-Reply-To: <120669.patch.2c4310feb323@nixpkgs.nixlore.dev>
References: <120669@nixpkgs.nixlore.dev> <120669.patch.2c4310feb323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120669#discussion_r619905975
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/signedjson/default.nix b/pkgs/development/python-modules/signedjson/default.nix
> @@ -1,24 +1,24 @@
> [...]
> -    sha256 = "0y5c9v4vx9hqpnca892gc9b4xgs4gp5xk6l1wma5ciz8zswp9yfs";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0280f8zyycsmd7iy65bs438flm7m8ffs1kcxfbvhi8hbazkqc19m";
>    };
>  
> -  propagatedBuildInputs = [ canonicaljson unpaddedbase64 pynacl typing-extensions ];
> +  propagatedBuildInputs = [ canonicaljson unpaddedbase64 pynacl typing-extensions setuptools-scm importlib-metadata ];

```suggestion
  nativeBuildInputs = [ setuptools-scm ];
  propagatedBuildInputs = [ canonicaljson unpaddedbase64 pynacl typing-extensions  importlib-metadata ];
```
shouldn't be needed at runtime
