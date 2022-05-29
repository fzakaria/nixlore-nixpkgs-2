From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pridefetch: init at 1.0.0
Date: Sun, 29 May 2022 09:33:14 +0000
Message-ID: <174095.rc884241092@nixpkgs.nixlore.dev>
In-Reply-To: <174095.patch.f598554c7344@nixpkgs.nixlore.dev>
References: <174095@nixpkgs.nixlore.dev> <174095.patch.f598554c7344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174095#discussion_r884241092
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pridefetch/default.nix b/pkgs/tools/misc/pridefetch/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    (python39.withPackages (pythonPackages: with pythonPackages; [
> +      distro
> +    ]))
> +    zip
> +  ];
> +  dontUnpack = true;
> +  buildPhase = ''
> +    mkdir $out

Typically build products aren't moved to `$out` in the build phase.

Here's my proposed division of the work between the two phases (I'd also be fine with putting everything in `installPhase`, given that I can't decide whether "zipping a directory and slapping a shebang on top" qualifies as "build" or "install"):

- in the build phase, create the `pridefetch` executable in the current directory (and make it executable).

- in the install phase, `mkdir -p $out/bin` and move `pridefetch` there.

And whatever you do, don't forget to add [phase hooks](https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/missing-phase-hooks.md).
