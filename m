From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.invocations: init at 2.6.0
Date: Sun, 27 Mar 2022 20:42:08 +0000
Message-ID: <165911.rc835959911@nixpkgs.nixlore.dev>
In-Reply-To: <165911.rc835888994@nixpkgs.nixlore.dev>
References: <165911@nixpkgs.nixlore.dev> <165911.rc835888994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165911#discussion_r835959911
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/invocations/default.nix b/pkgs/development/python-modules/invocations/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      --replace "semantic_version>=2.4,<2.7" "semantic_version" \
> +      --replace "tabulate==0.7.5" "tabulate"
> +  '';
> +
> +  propagatedBuildInputs = [ blessings invoke releases semantic-version tabulate twine ];
> +
> +  # There's an error loading the test suite: https://gist.github.com/samuela/ade41eb30b3029b5f4b706d7c012b2bd.
> +  doCheck = false;

Addressed in https://github.com/NixOS/nixpkgs/commit/82761fb688373e2ca6f08b1f4e718a4f5859eaba and https://github.com/NixOS/nixpkgs/commit/5e7bced95e9e0114653435528c1cdb8e03d48491.
