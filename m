From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Tue, 11 Jan 2022 16:46:58 +0000
Message-ID: <153896.rc782340298@nixpkgs.nixlore.dev>
In-Reply-To: <153896.patch.12e1a3595cdb@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.patch.12e1a3595cdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r782340298
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yacs/default.nix b/pkgs/development/python-modules/yacs/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "sha256-nO8FL4tTkfTthXYXxXORLieFwvn780DDxfrxC9EUUJ0=";
> +  };
> +
> +  propagatedBuildInputs = [ pyyaml ];
> +
> +  pythonImportsCheck = [ "yacs" ];
> +  checkPhase = ''
> +    python yacs/tests.py

For compatibility with alternative interpreters (e.g. pypy)
```suggestion
    ${python.interpreter} yacs/tests.py
```
