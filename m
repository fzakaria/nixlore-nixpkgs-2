From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c64-debugger: init at 0.64.58.6
Date: Mon, 13 Feb 2023 19:32:51 +0000
Message-ID: <216123.rc1104930716@nixpkgs.nixlore.dev>
In-Reply-To: <216123.rc1104562840@nixpkgs.nixlore.dev>
References: <216123@nixpkgs.nixlore.dev> <216123.rc1104562840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216123#discussion_r1104930716
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/c64-debugger/default.nix b/pkgs/applications/emulators/c64-debugger/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/c64-debugger/code";
> +    rev = "f97772e3f5c8b4fa99e8ed212ed1c4cb1e2389f1";
> +    sha256 = "sha256-3SR73AHQlYSEYpJLtQ/aJ1UITZGq7aA9tQKxBsn/yuc=";
> +  };
> +
> +  buildInputs = [
> +    pkgs.alsa-lib

Hard to explain without buzzwords.

- finer control of inputs.

  Passing the whole `pkgs` as a global attribute hinders the possibility of choosing each input. (This can be circumvented, tho.)

- cross-compilation.

  Sometimes the packages used as `buildInputs` are distinct from those used as `nativeBuildInputs`, because the platform used for compilation is not necessarily the same used for running the resulting executable. 

  Therefore the `pkgs` used at build time (usually listed under `nativeBuildInputs`) are different from the `pkgs` used at runtime (usually `buildInputs`). 

  So, passing `pkgs` as a global attribute forces both to be the same, making the derivation less amenable to cross compilation.

  (The current implementation of callPackage does some dark magic to pick the correct packages - but it only works by being explicit, not using global `pkgs`.)
