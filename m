From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 14 Jan 2021 05:25:39 +0000
Message-ID: <108562.rc557051269@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc556636409@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc556636409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r557051269
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/symbolic/default.nix b/pkgs/development/octave-modules/symbolic/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      overridenPython = let
> +        packageOverrides = self: super: {
> +          sympy = super.sympy.overridePythonAttrs (old: rec {
> +            version = python2Packages.sympy.version;
> +            src = python2Packages.sympy.src;
> +          });
> +        };
> +      in python.override {inherit packageOverrides; self = overridenPython; };

Correct. I have a branch that I am currently working on, where there is a `wrap.sh` helper script that is used during environment creation. On that branch, I identified the issue and fixed it (quite literally last night).

This will be fixed when I merge that particular branch back into this PR branch.
