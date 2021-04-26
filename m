From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.signedjson: fix build
Date: Mon, 26 Apr 2021 12:18:34 +0000
Message-ID: <120669.rc620241426@nixpkgs.nixlore.dev>
In-Reply-To: <120669.rc620037419@nixpkgs.nixlore.dev>
References: <120669@nixpkgs.nixlore.dev> <120669.rc620037419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120669#discussion_r620241426
X-GitHub-Login: ajs124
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

Apparently `typing-extensions` is needed:
```
ERROR: Could not find a version that satisfies the requirement typing-extensions>=3.5 (from signedjson)
ERROR: No matching distribution found for typing-extensions>=3.5
builder for '/nix/store/aj8lsyi88f9xw2wnmslvh1gmf92c9qbw-python3.9-signedjson-1.1.1.drv' failed with exit code 1
```
```
ERROR: Could not find a version that satisfies the requirement importlib-metadata (from signedjson)
ERROR: No matching distribution found for importlib-metadata
builder for '/nix/store/mhy3va7r5yig7a7rn8bl3i2jbvngibcm-python3.8-signedjson-1.1.1.drv' failed with exit code 1
```

I can't test python 3.10, because canonicaljson fails.
```
builder for '/nix/store/5j2liar6pj5nb0s8iy4i7bq4g5cy0478-python3.10-canonicaljson-1.4.0.drv' failed with exit code 1
```
