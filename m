From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librecast: init at 0.7-RC3
Date: Fri, 11 Aug 2023 05:10:38 +0000
Message-ID: <248431.rc1290900040@nixpkgs.nixlore.dev>
In-Reply-To: <248431.patch.b1a0e89561a0@nixpkgs.nixlore.dev>
References: <248431@nixpkgs.nixlore.dev> <248431.patch.b1a0e89561a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248431#discussion_r1290900040
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lcrq/default.nix b/pkgs/development/libraries/lcrq/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.1.0";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "librecast";
> +    repo = "lcrq";
> +    rev = "v${version}";
> +    sha256 = "sha256-s8+uTF6GQ76wG1zoAxqCaVT1J5Rd7vxPKX4zbQx6ro4=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
