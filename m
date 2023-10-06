From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reactphysics3d: init at 0.9.0
Date: Fri, 06 Oct 2023 06:59:21 +0000
Message-ID: <258555.rc1348319460@nixpkgs.nixlore.dev>
In-Reply-To: <258555.rc1348317012@nixpkgs.nixlore.dev>
References: <258555@nixpkgs.nixlore.dev> <258555.rc1348317012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258555#discussion_r1348319460
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/reactphysics3d/default.nix b/pkgs/development/libraries/reactphysics3d/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "reactphysics3d";
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "DanielChappuis";
> +    repo = "reactphysics3d";
> +    rev = "v${finalAttrs.version}";

In the latter case, there would be *some* error reporting, on overrding the version rather than just substituting the old sources (as it would happen now).

At the end, whatever you do, an explicit override of the `src` will always be required, and therefore using `finalAttrs` in the definition of `src` doesn't make sense.
