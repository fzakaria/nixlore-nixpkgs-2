From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rcshist: init at 1.04
Date: Sun, 08 May 2022 03:23:45 +0000
Message-ID: <158533.rc867428853@nixpkgs.nixlore.dev>
In-Reply-To: <158533.rc867427536@nixpkgs.nixlore.dev>
References: <158533@nixpkgs.nixlore.dev> <158533.rc867427536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158533#discussion_r867428853
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/rcshist/default.nix b/pkgs/applications/version-management/rcshist/default.nix
> @@ -0,0 +1,22 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +}:
> +stdenv.mkDerivation

This is output of `alejandra` couple months ago. Today it does following:

```
{
  lib,
  stdenv,
  fetchurl,
}:
stdenv.mkDerivation
{
  pname = "rcshist";
  version = "1.04";
  src = fetchurl {
    url = "https://invisible-island.net/datafiles/release/rcshist.tar.gz";
    sha256 = "01ab3xwgm934lxr8bm758am3vxwx4hxx7cc9prbgqj5nh30vdg1n";
  };

  meta = {
    description = "Utitity to display complete revision history of a set of RCS files";
    homepage = "https://invisible-island.net/rcshist/rcshist.html";
    license = lib.licenses.bsd2;
    maintainers = [lib.maintainers.kaction];
    platforms = lib.platforms.unix;
  };
}
```
