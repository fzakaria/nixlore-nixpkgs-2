From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.txtai: init at 5.5.1
Date: Tue, 01 Aug 2023 13:32:09 +0000
Message-ID: <246489.rc1280653273@nixpkgs.nixlore.dev>
In-Reply-To: <246489.patch.2d692de75d3f@nixpkgs.nixlore.dev>
References: <246489@nixpkgs.nixlore.dev> <246489.patch.2d692de75d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246489#discussion_r1280653273
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -0,0 +1,146 @@
> [...]
> +    unittestCheckHook
> +  ] ++ optional-dependencies.api ++ optional-dependencies.similarity;
> +
> +  unittestFlagsArray = [
> +    "-s" "test/python" "-v"
> +  ];
> +
> +  passthru.optional-dependencies = optional-dependencies;

The optional-dependencies should come right after `propagatedBuildInputs`, since they're so closely related. 

Also, please put them here instead of in the let block, and expand lists to one item per line. Check how for example sqlalchemy handles concatenations.
