From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.6.0 -> 3.8.0
Date: Sun, 24 Jan 2021 05:14:20 +0000
Message-ID: <110652.rc563239140@nixpkgs.nixlore.dev>
In-Reply-To: <110652.rc563226145@nixpkgs.nixlore.dev>
References: <110652@nixpkgs.nixlore.dev> <110652.rc563226145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110652#discussion_r563239140
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -166,11 +176,24 @@ in stdenv.mkDerivation rec {
> [...]
> -    # rebuild binaries, we use npm here, as yarn does not provider alternative
> -    # that would not atempt to try to reinstall everything and break out
> +    '' + stdenv.lib.strings.optionalString stdenv.isDarwin ''
> +
> +    # Playwright is only needed for tests, we can disable it for builds.
> +    # There's an environment variable to disable downloads, but the package makes a breaking call to
> +    # sw_vers before that variable is checked.
> +    patch -p1 -i ${./darwin-playwright.patch}

👍 That should work, I'll update it and test that it still builds on both platforms. Will do the same for the other patch
