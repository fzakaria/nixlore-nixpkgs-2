From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unionfs-fuse: enable darwin
Date: Tue, 09 Mar 2021 08:36:16 +0000
Message-ID: <115318.rc590072752@nixpkgs.nixlore.dev>
In-Reply-To: <115318.patch.5a49c9599d8b@nixpkgs.nixlore.dev>
References: <115318@nixpkgs.nixlore.dev> <115318.patch.5a49c9599d8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115318#discussion_r590072752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/unionfs-fuse/default.nix b/pkgs/tools/filesystems/unionfs-fuse/default.nix
> @@ -11,24 +11,31 @@ stdenv.mkDerivation rec {
> [...]
>    # Put the unionfs mount helper in place as mount.unionfs-fuse. This makes it
>    # possible to do:
>    #   mount -t unionfs-fuse none /dest -o dirs=/source1=RW,/source2=RO
>    #
>    # This must be done in preConfigure because the build process removes
>    # helper from the source directory during the build.
> -  preConfigure = ''
> +  preConfigure = lib.optionals (!stdenv.isDarwin) ''

```suggestion
  preConfigure = lib.optionalString (!stdenv.isDarwin) ''
```
