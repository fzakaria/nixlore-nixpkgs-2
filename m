From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.{sseclient-py,python-nest}: init
Date: Fri, 02 Oct 2020 21:19:25 +0000
Message-ID: <98641.rc499054966@nixpkgs.nixlore.dev>
In-Reply-To: <98641.patch.e0107315e404@nixpkgs.nixlore.dev>
References: <98641@nixpkgs.nixlore.dev> <98641.patch.e0107315e404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98641#discussion_r499054966
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-nest/default.nix b/pkgs/development/python-modules/python-nest/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "b45100440577ca35061e08dda48fddcc49f214eb";
> +    sha256 = "0w5iv08pvlb79q078lscd2wpy5i3m3hynl3lkw8pv5l2ik3ln3i1";
> +  };
> +
> +  propagatedBuildInputs = [ python-dateutil requests six sseclient-py ];
> +
> +  # no tests
> +  doCheck = false;

Tests are important to know early when something breaks. If there are no tests there should be at least a `pythonImportsCheck`.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck
