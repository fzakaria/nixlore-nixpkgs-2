From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Thu, 27 May 2021 11:09:59 +0000
Message-ID: <122158.rc640523681@nixpkgs.nixlore.dev>
In-Reply-To: <122158.patch.2f46d77e2806@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev> <122158.patch.2f46d77e2806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#discussion_r640523681
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -0,0 +1,167 @@
> [...]
> +  # Map package name + version to git commit SHA for packages with a git source.
> +  namesGitShas = builtins.listToAttrs (
> +    builtins.map nameGitSha (builtins.filter (pkg: lib.hasPrefix "git+" pkg.source) depPackages)
> +  );
> +
> +  nameGitSha = pkg: let gitParts = parseGit pkg.source; in {
> +    name = "${pkg.name}-${pkg.version}";
> +    value = gitParts.sha;

This is where I think `gitParts` could be `null`.
