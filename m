From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: init at 5.14.14
Date: Fri, 22 Oct 2021 11:00:27 +0000
Message-ID: <139672.rc734441484@nixpkgs.nixlore.dev>
In-Reply-To: <139672.patch.fb4c3dec25de@nixpkgs.nixlore.dev>
References: <139672@nixpkgs.nixlore.dev> <139672.patch.fb4c3dec25de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139672#discussion_r734441484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/linux-manual/default.nix b/pkgs/data/documentation/linux-manual/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "linux-manual";
> +  version = "5.14.14";
> +
> +  src = fetchurl {
> +    url = "mirror://kernel/linux/kernel/v5.x/linux-${version}.tar.xz";
> +    sha256 = "0snh17ah49wmfmazy6x42rhvl484h657y0iq4l09a885sjb4xzsd";
> +  };

```suggestion
  src = linuxPackages_latest.kernel.src;
```
