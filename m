From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.perfplot: 0.5.0 -> 0.8.4, fix build by packaging new dependencies
Date: Sun, 11 Oct 2020 10:39:38 +0000
Message-ID: <100168.rc502897709@nixpkgs.nixlore.dev>
In-Reply-To: <100168.rc502854555@nixpkgs.nixlore.dev>
References: <100168@nixpkgs.nixlore.dev> <100168.rc502854555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100168#discussion_r502897709
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dufte/default.nix b/pkgs/development/python-modules/dufte/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +  format = "pyproject";
> +
> +  propagatedBuildInputs = [
> +    importlib-metadata
> +    matplotlib
> +    numpy
> +  ];

Did we ever consider making these "backport" libraries simply evaluate to null (or something else harmless/empty) on a non-applicable python version?
