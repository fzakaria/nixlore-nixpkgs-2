From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyper: 3.0.2 -> 3.1.2 and fix for desktop files
Date: Wed, 04 Aug 2021 13:23:05 +0000
Message-ID: <132395.rc682610943@nixpkgs.nixlore.dev>
In-Reply-To: <132395.patch.1670ce389b07@nixpkgs.nixlore.dev>
References: <132395@nixpkgs.nixlore.dev> <132395.patch.1670ce389b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132395#discussion_r682610943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/hyper/default.nix b/pkgs/applications/terminal-emulators/hyper/default.nix
> @@ -1,36 +1,57 @@
> [...]
>    src = fetchurl {
> -    url = "https://github.com/zeit/hyper/releases/download/${version}/hyper_${version}_amd64.deb";
> -    sha256 = "0fv4wv5f8nc739bna83qxmgrvvbyq4w9ch764q2f12wjygrz336p";
> +    url = "https://github.com/vercel/hyper/releases/download/v${version}/hyper_${version}_amd64.deb";
> +    sha256 = "0j999z649k63rnr1lpbansaxnkrhrp73jdrdmslgnwbh7z1wsp9p";
> +  };
> +
> +  buildInputs = [ copyDesktopItems dpkg ];

```suggestion
  nativeBuildInputs = [ copyDesktopItems dpkg ];
```
