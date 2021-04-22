From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: devshell for hands-on onboarding
Date: Thu, 22 Apr 2021 10:37:52 +0000
Message-ID: <119966.rc618285495@nixpkgs.nixlore.dev>
In-Reply-To: <119966.rc618237718@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev> <119966.rc618237718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966#discussion_r618285495
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -63,6 +63,11 @@
>        });
>  
>        checks.x86_64-linux.tarball = jobs.tarball;
> +      devShell = {
> +        x86_64-linux = import ./shell.nix { system = "x86_64-linux"; };
> +        x86_64-darwin = import ./shell.nix { system = "x86_64-darwin"; };
> +        aarch64-linux = import ./shell.nix { system = "aarch64-linux"; };

When writing I had a bad stomach feeling, already. :wink:

`numtide/flake-utils` has a `defaultSystem`. Do we have something similar to enumerate on the "blessed" set of systems as flake spec requires?

Maybe we also could just add those two to suport 'most common' platforms? What do you think?
