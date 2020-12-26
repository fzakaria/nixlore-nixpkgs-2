From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: removing symfollow
Date: Sat, 26 Dec 2020 16:59:41 +0000
Message-ID: <107634.rc549010993@nixpkgs.nixlore.dev>
In-Reply-To: <107634.patch.c12fdec39d60@nixpkgs.nixlore.dev>
References: <107634@nixpkgs.nixlore.dev> <107634.patch.c12fdec39d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107634#discussion_r549010993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
> @@ -12,6 +12,9 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./rtcwake-search-PATH-for-shutdown.patch
> +    # Remove patch below in 2.36.2, see https://github.com/karelzak/util-linux/issues/1193
> +    (fetchpatch { url = "https://github.com/karelzak/util-linux/commit/52f730e47869ce630fafb24fd46f755dc7ffc691.patch";
> +                  sha256 = "0lxmric30fqqb08cz225mvwpabas7rqp5w5h3m9z49pk0mybx4ja"; })

```suggestion
    # Remove patch below in 2.36.2, see https://github.com/karelzak/util-linux/issues/1193
    (fetchpatch {
      url = "https://github.com/karelzak/util-linux/commit/52f730e47869ce630fafb24fd46f755dc7ffc691.patch";
      sha256 = "0lxmric30fqqb08cz225mvwpabas7rqp5w5h3m9z49pk0mybx4ja";
    })
```

You need to add fetchpatch to inputs.
