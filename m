From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow-datasets: 4.8.2 -> 4.9.2
Date: Tue, 18 Jul 2023 05:53:09 +0000
Message-ID: <243010.rc1266255197@nixpkgs.nixlore.dev>
In-Reply-To: <243010.rc1266052326@nixpkgs.nixlore.dev>
References: <243010@nixpkgs.nixlore.dev> <243010.rc1266052326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243010#discussion_r1266255197
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwcli/default.nix b/pkgs/development/python-modules/mwcli/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    docopt
> +    para
> +  ];
> +
> +  # Tests require mwxml
> +  doCheck = false;

The problem with `mwxml` and `mwcli` is that they both "depend" on each other.
Usually, when encountering these circular dependencies scenarios in nixpkgs, we have no other choice than disabling the impacted tests on one of the two packages.
Like so, A still depends on B, but B can be built without A.
