From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytalk: init at 3.3.0
Date: Fri, 12 Jun 2020 20:12:50 +0000
Message-ID: <89857.rc439621992@nixpkgs.nixlore.dev>
In-Reply-To: <89857.patch.1d474cb58061@nixpkgs.nixlore.dev>
References: <89857@nixpkgs.nixlore.dev> <89857.patch.1d474cb58061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89857#discussion_r439621992
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ytalk/default.nix b/pkgs/applications/networking/instant-messengers/ytalk/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchurl, ncurses }:
> +
> +stdenv.mkDerivation rec {
> +  name = "ytalk-${version}";
> +  version = "3.3.0";
> +
> +  src = fetchurl {
> +    url = "ftp://ftp.ourproject.org/pub/ytalk/${name}.tar.gz";

```suggestion
  pname = "ytalk";
  version = "3.3.0";

  src = fetchurl {
    url = "ftp://ftp.ourproject.org/pub/ytalk/${pname}-${version}.tar.gz";
```
