From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ekam: init at 2021-09-18
Date: Sat, 16 Oct 2021 16:47:56 +0000
Message-ID: <141064.rc730285933@nixpkgs.nixlore.dev>
In-Reply-To: <141064.patch.6ecdd5dadea2@nixpkgs.nixlore.dev>
References: <141064@nixpkgs.nixlore.dev> <141064.patch.6ecdd5dadea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141064#discussion_r730285933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/capnproto/default.nix b/pkgs/development/libraries/capnproto/default.nix
> @@ -1,12 +1,18 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://capnproto.org/capnproto-c++-${version}.tar.gz";
> -    sha256 = "sha256-soBUp6K/6kK/w5LI0AljDZTXLozoaiOtbxi15yV0Bk8=";
> +  # We fetch from GitHub, rather than use a release tarball, so that
> +  # ekam (pkgs/development/tools/build-managers/ekam/default.nix) will
> +  # build successfully.  Building ekam requires certain ekam rule
> +  # files that are in capnproto.git but are not in release tarballs.

```suggestion
  # release tarballs are missing some ekam rules
```
