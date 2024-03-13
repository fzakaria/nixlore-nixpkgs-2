From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g3kb-switch: init at 1.3
Date: Wed, 13 Mar 2024 15:39:06 +0000
Message-ID: <243032.c1994698618@nixpkgs.nixlore.dev>
In-Reply-To: <243032@nixpkgs.nixlore.dev>
References: <243032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243032#issuecomment-1994698618
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CI is pretty clear about what to do:

> - Because pkgs/by-name/g3/g3kb-switch exists, the attribute `pkgs.g3kb-switch` must be defined like
>
>    g3kb-switch = callPackage ./pkgs/by-name/g3/g3kb-switch/package.nix { /* ... */ };
>
>  However, in this PR, the second argument is empty. See the definition in pkgs/top-level/all-packages.nix:3826:
>
>    g3kb-switch = callPackage ../by-name/g3/g3kb-switch/package.nix { };
>
>  Such a definition is provided automatically and therefore not necessary. Please remove it.
>
> This PR introduces additional instances of discouraged patterns as listed above. Merging is discouraged but would not break the base branch.
