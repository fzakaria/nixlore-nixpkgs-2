From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unify: init at 0.5
Date: Wed, 21 Apr 2021 16:41:18 +0000
Message-ID: <120085.rc617712723@nixpkgs.nixlore.dev>
In-Reply-To: <120085.patch.3ff8a6406e30@nixpkgs.nixlore.dev>
References: <120085@nixpkgs.nixlore.dev> <120085.patch.3ff8a6406e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120085#discussion_r617712723
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unify/default.nix b/pkgs/development/python-modules/unify/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "myint";
> +    repo = "unify";
> +    rev = "v${version}";
> +    sha256 = "1l6xxygaigacsxf0g5f7w5gpqha1ava6mcns81kqqy6vw91pyrbi";
> +  };
> +
> +  propagatedBuildInputs = [ untokenize ];

```suggestion
  propagatedBuildInputs = [ untokenize ];
  
  checkPhase = ''
    ${python.interpreter} -m unittest discover
  '';
```

Explicitly call the test suite and don't rely on `python setup.py test`, which is deprecated.

Requires you to import `python` in the function signature.
