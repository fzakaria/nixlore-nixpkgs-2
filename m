From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: init at 1.2.13
Date: Wed, 16 Feb 2022 12:37:39 +0000
Message-ID: <160251.rc807905628@nixpkgs.nixlore.dev>
In-Reply-To: <160251.rc807474424@nixpkgs.nixlore.dev>
References: <160251@nixpkgs.nixlore.dev> <160251.rc807474424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160251#discussion_r807905628
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/distrobox/default.nix b/pkgs/applications/virtualization/distrobox/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "distrobox";
> +  version = "1.2.13";
> +
> +  src = fetchurl {
> +    url = "https://github.com/89luca89/distrobox/archive/refs/tags/1.2.13.tar.gz";
> +    sha256 = "00x6rrw1z2z2w1aw2l2v773n25rd25d8fmvz45i188gjp316kyq1";
> +  };

`fetchFromGitHub` grabs the release tarball. E.g., 

```
  src = fetchFromGitHub {
    owner = "89luca89";
    repo = pname;
    rev = version;
    hash = "sha256-ZP5qtbjDtBZ2uT1DOSvSnfHyTlirr0oCEXhiLO1ydz0=";
  };
```

This should also allow to use `nix-update` and doesn't require an additional update script.
