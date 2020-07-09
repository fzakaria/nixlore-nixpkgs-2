From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chore: add typed pr templates
Date: Thu, 09 Jul 2020 15:56:53 +0000
Message-ID: <92676.rc452322822@nixpkgs.nixlore.dev>
In-Reply-To: <92676.rc451848281@nixpkgs.nixlore.dev>
References: <92676@nixpkgs.nixlore.dev> <92676.rc451848281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92676#discussion_r452322822
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE/module_update.md b/.github/PULL_REQUEST_TEMPLATE/module_update.md
> @@ -0,0 +1,64 @@
> [...]
> +```
> +
> +
> +
> +cat ./report.md
> +
> +
> +for cmd in $(ls ./results/**/**/**); do if $($cmd --help > /dev/null); then echo "- [x] \`$cmd --help\`: ok"; else "- [ ] \`$cmd --help\`: not ok -- tested otherwise"; fi; done

Nix is a functional package manager which also means that if you have changed inputs, the outputs change as well (i.e. if a `buildInput` changes, the affected derivation changes and has to be rebuilt).

For low-priority packages this isn't a problem, but if you update e.g. `openssl` or `glibc` (almost every single package depends on the latter for instance), a lot of packages have to be rebuilt. To make sure that folks using `master` to build their systems don't have to rebuild the world, those changes land on a different branch named `staging` first (see also https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md).

For those kind of packages it's basically impossible to run `nix-review`, so this shouldn't be listed as step to file a PR.

> Should they rather have a separate PR template?

Actually this is a good idea. We could add the following fields to such a template:

* Corresponding Hydra jobset (if any)
* Tested architectures (whether the contributor tested against x86/aarch64/etc).
