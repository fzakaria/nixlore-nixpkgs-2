From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.python-crontab: init at 2.5.1
Date: Fri, 20 Nov 2020 01:28:15 +0000
Message-ID: <103970.rc527335645@nixpkgs.nixlore.dev>
In-Reply-To: <103970.patch.ef90af465a34@nixpkgs.nixlore.dev>
References: <103970@nixpkgs.nixlore.dev> <103970.patch.ef90af465a34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103970#discussion_r527335645
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-crontab/default.nix b/pkgs/development/python-modules/python-crontab/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "4bbe7e720753a132ca4ca9d4094915f40e9d9dc8a807a4564007651018ce8c31";
> +  };
> +
> +  checkInputs = [ pytest ];
> +  checkPhase = "pytest --deselect=tests/test_compatibility.py::CompatTestCase::test_07_non_posix_shell";

Using the `pytestCheckHook` is preferrential. https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook

```suggestion
  checkInputs = [ pytestCheckHook ];
  
  pytestFlagsArray = [ "--deselect=tests/test_compatibility.py::CompatTestCase::test_07_non_posix_shell" ];
```
