From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Tue, 19 Apr 2022 08:07:01 +0000
Message-ID: <169232.rc852724205@nixpkgs.nixlore.dev>
In-Reply-To: <169232.patch.21a40059dd8d@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.patch.21a40059dd8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r852724205
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -69,17 +77,13 @@ stdenv.mkDerivation rec {
> [...]
> -  passthru.updateScript = ./update.sh;
> +  passthru = {
> +    updateScript = ./update.sh;
> +    tests.version = testVersion {
> +      package = _7zz;
> +      command = "7zz --help";
> +    };
> +  };

> installCheckPhase is similar to checkPhase, in what both means that if this test fail I don't even want this package to be build

> But if the idea is test only the current package, installCheckPhase generally makes more sense to me (of course, there could be exceptions).

https://github.com/NixOS/rfcs/pull/119#discussion_r783597367

I'd like to keep the `installCheckPhase` as-is for now until RFC0119 is ironed out.
