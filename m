From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mirage: 0.6.4 -> 0.7.0
Date: Sun, 14 Mar 2021 19:00:18 +0000
Message-ID: <115189.rc593945367@nixpkgs.nixlore.dev>
In-Reply-To: <115189.patch.c48af0327157@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev> <115189.patch.c48af0327157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189#discussion_r593945367
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
> @@ -16,28 +17,35 @@
> [...]
> +
>    nativeBuildInputs = [
>      git
> +    poetry-core
>    ];
>  
> +  patches = [ ./update-dependencies.patch ];
> +

This could also do with being a `substituteInPlace`, and there's often little point in bumping it up to a specific version as it just means the next person will have to manually bump the bumps next time a dependency is bumped in nixpkgs. Does it work if you switch them all to `= "*"`?

Also it would be nice to have a go at enabling some of the tests (or at least a `pythonImportsCheck`) if we're going to be messing with the dependencies now.
