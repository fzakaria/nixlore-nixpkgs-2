From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnbd: init at 1.7.2
Date: Sun, 28 Feb 2021 04:25:34 +0000
Message-ID: <114612.rc584231615@nixpkgs.nixlore.dev>
In-Reply-To: <114612.patch.c6f991fa7e34@nixpkgs.nixlore.dev>
References: <114612@nixpkgs.nixlore.dev> <114612.patch.c6f991fa7e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114612#discussion_r584231615
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnbd/default.nix b/pkgs/development/libraries/libnbd/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libnbd";
> +  version = "1.7.2";
> +
> +  src = fetchurl {
> +    url = "https://download.libguestfs.org/libnbd/1.7-development/${pname}-${version}.tar.gz";

```suggestion
    url = "https://download.libguestfs.org/libnbd/${lib.versions.majorMinor version}-development/${pname}-${version}.tar.gz";
```
