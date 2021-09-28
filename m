From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-otr: init at 2.0.1
Date: Tue, 28 Sep 2021 20:01:02 +0000
Message-ID: <139562.rc717919336@nixpkgs.nixlore.dev>
In-Reply-To: <139562.patch.4cc956b22b83@nixpkgs.nixlore.dev>
References: <139562@nixpkgs.nixlore.dev> <139562.patch.4cc956b22b83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139562#discussion_r717919336
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-otr/default.nix b/pkgs/development/python-modules/python3-otr/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ python3-application zope_interface cryptography gmpy2 ];
> +
> +  # remove if https://github.com/AGProjects/python3-otr/pull/1 merged
> +  patches = [ ./python3-otr-dep-name.patch ];
> +
> +  dontUseSetuptoolsCheck = true; # some tests fail with "TypeError: can't concat str to bytes"

Adding a

```
  postPatch = ''
    substituteInPlace test.py --replace "'foobar" "b'foobar"
  '';
```

fixes it. And it's something you might like to send upstream because their tests are clearly broken.

This does rather raise questions about the quality of this project.
