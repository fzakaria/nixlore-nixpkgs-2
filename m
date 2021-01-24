From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.6.0 -> 3.8.0
Date: Sun, 24 Jan 2021 06:23:15 +0000
Message-ID: <110652.rc563244803@nixpkgs.nixlore.dev>
In-Reply-To: <110652.rc563226200@nixpkgs.nixlore.dev>
References: <110652@nixpkgs.nixlore.dev> <110652.rc563226200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110652#discussion_r563244803
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -166,11 +176,24 @@ in stdenv.mkDerivation rec {
> [...]
> +    # Playwright is only needed for tests, we can disable it for builds.
> +    # There's an environment variable to disable downloads, but the package makes a breaking call to
> +    # sw_vers before that variable is checked.
> +    patch -p1 -i ${./darwin-playwright.patch}
> +
> +    # fsevents build fails on Darwin. It's an optional package, but the subsequent rebuild
> +    # treats it as mandatory
> +    patch -p1 -i ${./darwin-fsevents.patch}

The package is only installed on Darwin systems, so this one fails to patch on NixOS unless it's conditional.
