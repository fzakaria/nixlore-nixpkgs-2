From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Thu, 27 May 2021 11:10:28 +0000
Message-ID: <122158.rc640523992@nixpkgs.nixlore.dev>
In-Reply-To: <122158.patch.2f46d77e2806@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev> <122158.patch.2f46d77e2806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#discussion_r640523992
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -0,0 +1,167 @@
> [...]
> +let
> +  # Parse a git source into different components.
> +  parseGit = src:
> +    let
> +      parts = builtins.match ''git\+([^?]+)(\?rev=(.*))?#(.*)?'' src;
> +      rev = builtins.elemAt parts 2;
> +    in
> +      if parts == null then null

IIUC, this could mean `parseGit foo` evaluates to `null`, right? We use it below as `gitParts.sha` so wouldn't this crash at runtime?
