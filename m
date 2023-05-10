From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Wed, 10 May 2023 18:23:48 +0000
Message-ID: <231118.rc1190260620@nixpkgs.nixlore.dev>
In-Reply-To: <231118.patch.f72734a16dd8@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev> <231118.patch.f72734a16dd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118#discussion_r1190260620
X-GitHub-Login: unode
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

The full PR looks good to me.

Only interested in what errors the disabled tests are giving. Anything worth reporting upstream?
