From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyprecice: init at 2.3.0.1
Date: Tue, 01 Mar 2022 11:59:57 +0000
Message-ID: <162217.rc816706424@nixpkgs.nixlore.dev>
In-Reply-To: <162217.rc816150417@nixpkgs.nixlore.dev>
References: <162217@nixpkgs.nixlore.dev> <162217.rc816150417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162217#discussion_r816706424
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyprecice/default.nix b/pkgs/development/python-modules/pyprecice/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "precice";
> +    repo = "python-bindings";
> +    rev = "v${version}";
> +    sha256 = "sha256:1yz96pif63ms797bzxbfrjba4mgz7cz5dqrqghn5sg0g1b9qxnn5";
> +  };
> +
> +  propagatedBuildInputs = [ numpy mpi4py cython precice ];
> +  doCheck = false;

There are tests available but they all fail because they all require open mpi and this requires a network interface. I added the pythonImportsCheck
