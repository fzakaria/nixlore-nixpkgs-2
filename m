From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: patch failing test due to float comparison
Date: Fri, 15 Oct 2021 20:08:20 +0000
Message-ID: <141796.rc730088345@nixpkgs.nixlore.dev>
In-Reply-To: <141796.patch.b0ed9c837268@nixpkgs.nixlore.dev>
References: <141796@nixpkgs.nixlore.dev> <141796.patch.b0ed9c837268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141796#discussion_r730088345
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -44,6 +44,7 @@ stdenv.mkDerivation rec {
>        src = ./fix-paths.patch;
>        inherit asciidoc;
>      })
> +    ./test.patch # Upstream: https://gitlab.gnome.org/GNOME/tracker/-/issues/332

If the issue really only happens when compiling for i686 (e.g. `pkgsi686Linux.tracker`), we can make the patch conditional and target master:

```suggestion
  ] ++ lib.optionals stdenv.hostPlatform.system == "i686-linux" [
    # Fixes test_resource_get_set_simple failure due to float imprecision on i686.
    # https://gitlab.gnome.org/GNOME/tracker/-/issues/332
    ./fix-resource-test.patch
```
