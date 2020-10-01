From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastecdsa: init at 2.1.5
Date: Thu, 01 Oct 2020 17:17:47 +0000
Message-ID: <99194.rc498400076@nixpkgs.nixlore.dev>
In-Reply-To: <99194.rc497988529@nixpkgs.nixlore.dev>
References: <99194@nixpkgs.nixlore.dev> <99194.rc497988529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99194#discussion_r498400076
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastecdsa/default.nix b/pkgs/development/python-modules/fastecdsa/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    inherit pname version;
> +    sha256 = "d0772f7fe243e8a82d33e95c542ea6cc0ef7f3cfcced7440d6defa71a35addfa";
> +  };
> +
> +  buildInputs = [ gmp ];
> +
> +  # skip tests, most of them require being online to download test vectors
> +  doCheck = false;

I did this, but now other tests fail with:
``` python
ImportError while importing test module '/build/fastecdsa-2.1.5/fastecdsa/tests/encoding/test_asn1.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
fastecdsa/tests/encoding/test_asn1.py:5: in <module>
    from fastecdsa.keys import export_key, import_key, gen_keypair
fastecdsa/keys.py:7: in <module>
    from .ecdsa import verify
fastecdsa/ecdsa.py:5: in <module>
    from fastecdsa import _ecdsa
E   ImportError: cannot import name '_ecdsa' from 'fastecdsa' (/build/fastecdsa-2.1.5/fastecdsa/__init__.py)
```
Any ideas why? `/build/fastecdsa-2.1.5` looks spurious, but not sure where this is from ...
