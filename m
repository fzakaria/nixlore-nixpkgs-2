From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Tue, 23 May 2023 04:33:58 +0000
Message-ID: <231118.rc1201504632@nixpkgs.nixlore.dev>
In-Reply-To: <231118.rc1190260620@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev> <231118.rc1190260620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118#discussion_r1201504632
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
> @@ -5,34 +5,54 @@
> [...]
>  
> -  propagatedBuildInputs = [ numpy scipy cython networkx joblib pyyaml ];
> +  propagatedBuildInputs = [ numpy scipy torch networkx scikit-learn apricot-select ];
>  
> -  nativeCheckInputs = [ pandas nose ];  # as of 0.13.5, it depends explicitly on nose, rather than pytest.
> +  nativeCheckInputs = [ nose pytestCheckHook ];
> +
> +  # These tests seem to be broken as of 1.0.0

Upstream have now fixed these tests in master, but they haven't yet released a version with the fixed tests. The good news is that the only changes made in master are to the tests themselves. I will bump the version when they issue a release.
