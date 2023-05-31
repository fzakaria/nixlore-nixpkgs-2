From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitLab: support for private repositories
Date: Wed, 31 May 2023 19:03:26 +0000
Message-ID: <176950.rc1212184014@nixpkgs.nixlore.dev>
In-Reply-To: <176950.r1453966893@nixpkgs.nixlore.dev>
References: <176950@nixpkgs.nixlore.dev> <176950.r1453966893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176950#discussion_r1212184014
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab-fetch-private.nix b/nixos/tests/gitlab-fetch-private.nix
> @@ -0,0 +1,374 @@
> [...]
> +
> +      # The fetchers don't honor the OS trusted CAs as this would be impure.
> +      # To make it accept our custom (self-signed) CA, it must be added to cacert.
> +      #
> +      # Fetch as if the repo was public. This must fail.
> +      fetchAsPublic = pkgs.writeText "fetch-as-public.nix" ''
> +        let
> +          pkgs = import <nixpkgs> {};

We could save a lot of rebuilds of this test by pulling the evaluation of this expression out of the VM and into the main evaluation. Instead of using it in the main build though, we can push the `.drv` into the VM. That way we don't need `<nixpkgs>` in the VM, and we won't need to rebuild this test for every little unrelated change in the repo.

So you would write the example as if you're going to use it, but instead of referencing its outputs, you reference its `drvPath` and use `builtins.unsafeDiscardOutputDependency` to remove the output from the string context (it's odd that this step is necessary; wip. It is also not unsafe.)

Instead of `nix-build ${someFile}` you could use the low level `nix-store --realise` command:

    nix-store --realise ${builtins.unsafeDiscardOutputDependency example.drvPath}
