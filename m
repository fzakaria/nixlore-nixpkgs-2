From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Tue, 19 Apr 2022 09:11:14 +0000
Message-ID: <169232.rc852795816@nixpkgs.nixlore.dev>
In-Reply-To: <169232.rc852724205@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.rc852724205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r852795816
X-GitHub-Login: thiagokokada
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

And for development, I found it sufficient to run `nix-build -A _7zz.tests` instead of `nix-build -A _7zz`. This will run the tests, but since the tests depend on the package itself, they will also retrigger the package rebuild.
