From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Tue, 31 Aug 2021 07:39:07 +0000
Message-ID: <127790.rc699065078@nixpkgs.nixlore.dev>
In-Reply-To: <127790.r742381165@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev> <127790.r742381165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#discussion_r699065078
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
> @@ -100,19 +100,23 @@ re-enter the shell.
> [...]
> -mv bioc-packages.nix.new bioc-packages.nix
> -
>  Rscript generate-r-packages.R bioc-annotation > bioc-annotation-packages.nix.new
> -mv bioc-annotation-packages.nix.new bioc-annotation-packages.nix
> -
>  Rscript generate-r-packages.R bioc-experiment > bioc-experiment-packages.nix.new
> +
> +sleep 1

Which OS/filesystem has the locking issues? This doesn't sound like it's POSIX compliant, once the process exits the descriptors should be closed. I don't think we should be working around this by delaying an arbitrary amount.
