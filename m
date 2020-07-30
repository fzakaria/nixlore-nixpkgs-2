From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spacenav: init package and module
Date: Thu, 30 Jul 2020 13:54:34 +0000
Message-ID: <94234.rc463013270@nixpkgs.nixlore.dev>
In-Reply-To: <94234.patch.9283e339e47f@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev> <94234.patch.9283e339e47f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234#discussion_r463013270
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/spacenav/libspnav.nix b/pkgs/misc/spacenav/libspnav.nix
> @@ -0,0 +1,13 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "libspnav";
> +  version = "0.2.3";
> +  src = fetchurl {
> +    url = "https://github.com/FreeSpacenav/libspnav/releases/download/libspnav-0.2.3/libspnav-0.2.3.tar.gz";
> +    sha256 = "14qzbzpfdb0dfscj4n0g8h8n71fcmh0ix2c7nhldlpbagyxxgr3s";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "FreeSpacenav";
    repo = pname;
    rev = "v${version}";
    sha256 = "xxx";
  };
```
