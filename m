From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgovirt: 0.3.8 -> 0.3.9, virt-viewer: touchups
Date: Fri, 03 Feb 2023 18:37:17 +0000
Message-ID: <214384.rc1096137536@nixpkgs.nixlore.dev>
In-Reply-To: <214384.patch.d8ed555748b0@nixpkgs.nixlore.dev>
References: <214384@nixpkgs.nixlore.dev> <214384.patch.d8ed555748b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214384#discussion_r1096137536
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libgovirt/default.nix b/pkgs/applications/virtualization/libgovirt/default.nix
> @@ -1,46 +1,46 @@
> [...]
> +    sha256 = "sha256-sS/DV58tAH5D/vHcwPSz+MEHDC+2o/WLI8U8dmJDIXw=";
>    };
>  
> -  patches = lib.optionals stdenv.isDarwin [
> -    # The flag breaks the build on darwin and doesn't seem necessary
> -    ./no-version-script-ld-flag.patch
> +  # https://gitlab.gnome.org/GNOME/libgovirt/-/issues/9
> +  patches = [

Comments should go next to patches so that when another patch is added, they do not get orphaned:

```suggestion
  patches = [
    # https://gitlab.gnome.org/GNOME/libgovirt/-/issues/9
```
