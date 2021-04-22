From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: devshell for hands-on onboarding
Date: Thu, 22 Apr 2021 09:29:21 +0000
Message-ID: <119966.rc618237718@nixpkgs.nixlore.dev>
In-Reply-To: <119966.patch.5044f8d84b2b@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev> <119966.patch.5044f8d84b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966#discussion_r618237718
X-GitHub-Login: alyssais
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

Do we really have to manually list every platform here?  What happens to somebody who isn't on one of those three platforms?  (aarch64-darwin and powerpc64le-linux come to mind.)
