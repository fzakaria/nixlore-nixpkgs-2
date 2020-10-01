From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastecdsa: init at 2.1.5
Date: Thu, 01 Oct 2020 19:18:07 +0000
Message-ID: <99194.rc498463045@nixpkgs.nixlore.dev>
In-Reply-To: <99194.rc497988529@nixpkgs.nixlore.dev>
References: <99194@nixpkgs.nixlore.dev> <99194.rc497988529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99194#discussion_r498463045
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

That is mentioned in the setup.py and the following works if I skip the tests: `from fastecdsa import _ecdsa` , so I assume that is being built.
