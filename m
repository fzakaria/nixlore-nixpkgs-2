From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mkdocs:_1.2.1_->_1.2.2_pymdown-extensions:_init?= =?utf-8?q?_at_8.2_mkdocs-materia=E2=80=A6?=
Date: Tue, 21 Sep 2021 18:33:32 +0000
Message-ID: <138807.rc713317645@nixpkgs.nixlore.dev>
In-Reply-To: <138807.patch.8cf340a8e783@nixpkgs.nixlore.dev>
References: <138807@nixpkgs.nixlore.dev> <138807.patch.8cf340a8e783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138807#discussion_r713317645
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/mkdocs/default.nix b/pkgs/development/tools/documentation/mkdocs/default.nix
> @@ -30,26 +29,11 @@ buildPythonApplication rec {
> [...]
> -  disabledTests = [
> -    # Don't start a test server
> -    "testing_server"
> -  ];
> -
>    pythonImportsCheck = [ "mkdocs" ];
>  
> +  doCheck = false;

It should still be possible to run the tests even if upstream moved to `tox`.

```bash
  checkPhase = ''
    ${python.interpreter} -m unittest discover -p "*tests.py" mkdocs
  '';
```
