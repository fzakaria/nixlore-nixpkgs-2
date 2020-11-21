From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.python-crontab: init at 2.5.1
Date: Sat, 21 Nov 2020 09:46:26 +0000
Message-ID: <103970.rc528175509@nixpkgs.nixlore.dev>
In-Reply-To: <103970.rc527335645@nixpkgs.nixlore.dev>
References: <103970@nixpkgs.nixlore.dev> <103970.rc527335645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103970#discussion_r528175509
X-GitHub-Login: kfollesdal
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

Thanks @mweinelt and @jonringer for comments. Have now updated to use `disabledTests`. At the moment it is only one test with this name. If the package get another test with same name at some point. We will probably also disable it, since we have "non_posix" in the name.
