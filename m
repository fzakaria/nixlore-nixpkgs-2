From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Thu, 10 Aug 2023 12:37:05 +0000
Message-ID: <203093.rc1290060867@nixpkgs.nixlore.dev>
In-Reply-To: <203093.rc1286395039@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev> <203093.rc1286395039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#discussion_r1290060867
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylatex/default.nix b/pkgs/development/python-modules/pylatex/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    withMatrices = [ numpy ];
> +    withQuantities = [ numpy quantities ];
> +  };
> +
> +  propagatedBuildInputs = [ ordered-set ] ++
> +    passthru.optional-dependencies.withMatplotlib ++
> +    passthru.optional-dependencies.withMatrices ++
> +    passthru.optional-dependencies.withQuantities;

~~Then please add a comment stating that you've deemed their inclusion common enough to be the default.~~
As Fridh says, please remove these.
