From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spacenav: init package and module
Date: Thu, 30 Jul 2020 13:54:48 +0000
Message-ID: <94234.rc463013455@nixpkgs.nixlore.dev>
In-Reply-To: <94234.patch.9283e339e47f@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev> <94234.patch.9283e339e47f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234#discussion_r463013455
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/spacenav/spacenavd.nix b/pkgs/misc/spacenav/spacenavd.nix
> @@ -0,0 +1,13 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "spacenavd";
> +  version = "0.7.1";
> +  src = fetchurl {
> +    url = "https://github.com/FreeSpacenav/spacenavd/releases/download/v0.7.1/spacenavd-0.7.1.tar.gz";
> +    sha256 = "0awxa90rqmpvwa04fy1wz0hq0cq4c579h5hgmjdwgavxhjdy2rlj";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "FreeSpacenav";
    repo = pname;
    rev = "v${version}";
    sha256 = "xxx";
```
