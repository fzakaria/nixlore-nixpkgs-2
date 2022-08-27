From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile_3_0: Enable parallel build when not cross-compiling
Date: Sat, 27 Aug 2022 20:24:12 +0000
Message-ID: <188254.rc956620164@nixpkgs.nixlore.dev>
In-Reply-To: <188254.patch.63845e0cde2d@nixpkgs.nixlore.dev>
References: <188254@nixpkgs.nixlore.dev> <188254.patch.63845e0cde2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188254#discussion_r956620164
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
> @@ -61,13 +61,7 @@ builder rec {
> [...]
> -  # According to Bernhard M. Wiedemann <bwiedemann suse de> on
> -  # #reproducible-builds on irc.oftc.net, (2020-01-29): they had to build
> -  # Guile without parallel builds to make it reproducible.
> -  #
> -  # re: https://issues.guix.gnu.org/issue/20272
> -  # re: https://build.opensuse.org/request/show/732638
> -  enableParallelBuilding = false;
> +  enableParallelBuilding = (stdenv.buildPlatform == stdenv.hostPlatform);

Please add comment and remove unneeded parenthesis.
