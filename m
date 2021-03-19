From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shticker-book-unwritten: init at 1.0.3
Date: Fri, 19 Mar 2021 22:20:28 +0000
Message-ID: <115422.rc598002745@nixpkgs.nixlore.dev>
In-Reply-To: <115422.patch.897cbe092899@nixpkgs.nixlore.dev>
References: <115422@nixpkgs.nixlore.dev> <115422.patch.897cbe092899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115422#discussion_r598002745
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shticker-book-unwritten/default.nix b/pkgs/games/shticker-book-unwritten/default.nix
> @@ -0,0 +1,58 @@
> +{ alsaLib, buildFHSUserEnv, fetchFromGitHub, lib, libX11, libXext, libglvnd, openssl, pkg-config, rustPlatform, stdenvNoCC }:

Only the dependencies for the unwrapped version should be included. Use the `targetPkgs` function to bring in other runtime dependencies for the buildFHSUserEnv
```suggestion
{ buildFHSUserEnv, fetchFromGitHub, lib, openssl, pkg-config, rustPlatform }:
```
