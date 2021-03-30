From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.docx2python: init at unstable-2020-11-15
Date: Tue, 30 Mar 2021 14:11:16 +0000
Message-ID: <107299.rc604133673@nixpkgs.nixlore.dev>
In-Reply-To: <107299.rc546476546@nixpkgs.nixlore.dev>
References: <107299@nixpkgs.nixlore.dev> <107299.rc546476546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107299#discussion_r604133673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docx2python/default.nix b/pkgs/development/python-modules/docx2python/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = pname;
> +    rev = "21b2edafc0a01a6cfb73aefc61747a65917e2cad";
> +    sha256 = "1nwg17ziwm9a2x7yxsscj8zgc1d383ifsk5w7qa2fws6gf627kyi";
> +  };
> +
> +  preCheck = "cd test"; # Tests require the `test/resources` folder to be accessible
> +  checkInputs = [ pytestCheckHook ];
> +  disabledTests = [ "test_docx2python.py" "test_docx_context.py" "test_google_docs.py" ]; # Failing tests

```suggestion
  disabledTests = [
  	# asserts related to file deletions fail
    "test_docx2python.py"
    "test_docx_context.py"
    "test_google_docs.py"
  ];
```
