From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glslls: init at 0.4.1
Date: Sat, 05 Aug 2023 17:27:38 +0000
Message-ID: <247286.rc1285092267@nixpkgs.nixlore.dev>
In-Reply-To: <247286.patch.7592e571ddc8@nixpkgs.nixlore.dev>
References: <247286@nixpkgs.nixlore.dev> <247286.patch.7592e571ddc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247286#discussion_r1285092267
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/glslls/default.nix b/pkgs/development/tools/language-servers/glslls/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "glslls";
> +  version = "0.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "svenstaro";
> +    repo = "glsl-language-server";
> +    rev = version;
> +    sha256 = "sha256-UgQXxme0uySKYhhVMOO7+EZ4BL2s8nmq9QxC2SFQqRg=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
