From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: init at 2.19.1
Date: Sat, 29 Jan 2022 02:00:44 +0000
Message-ID: <144306.rc794983291@nixpkgs.nixlore.dev>
In-Reply-To: <144306.patch.f328da45aeb0@nixpkgs.nixlore.dev>
References: <144306@nixpkgs.nixlore.dev> <144306.patch.f328da45aeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144306#discussion_r794983291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/findimagedupes/default.nix b/pkgs/development/perl-modules/findimagedupes/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  # fetching this from GitHub does not contain the correct version number
> +  src = fetchurl {
> +    url = "http://www.jhnc.org/findimagedupes/findimagedupes-${version}.tar.gz";
> +    sha256 = "sha256-5NBPoXNZays5wzpQYar4uZZb0P/zB7fdecE+SjkJjcI=";
> +  };
> +
> +  # Work around the "unpacker appears to have produced no directories"
> +  setSourceRoot = "sourceRoot=`pwd`";

```suggestion
  setSourceRoot = "sourceRoot=$(pwd)";
```
backticks are legacy.
