From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastecdsa: init at 2.1.5
Date: Thu, 01 Oct 2020 05:17:09 +0000
Message-ID: <99194.rc497988529@nixpkgs.nixlore.dev>
In-Reply-To: <99194.patch.f70ecb65e718@nixpkgs.nixlore.dev>
References: <99194@nixpkgs.nixlore.dev> <99194.patch.f70ecb65e718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99194#discussion_r497988529
X-GitHub-Login: mweinelt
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

There are two test files specifically that require downloading third-party files: https://github.com/AntonKueltz/fastecdsa/search?q=urlopen.

I believe it should be feasible to get the tests up and running using `pytestCheckHook` and 

```
pytestFlags = [
   "--ignore=fastecdsa/tests/test_wycheproof_vectors.py"
   "--ignore=fastecdsa/tests/test_rfc6979_ecdsa.py"
];
```
