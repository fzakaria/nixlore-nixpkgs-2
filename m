From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: 3.5.2 -> 3.6.0.1
Date: Fri, 18 Nov 2022 23:01:05 +0000
Message-ID: <201730.rc1026961115@nixpkgs.nixlore.dev>
In-Reply-To: <201730.patch.7295e4a728a8@nixpkgs.nixlore.dev>
References: <201730@nixpkgs.nixlore.dev> <201730.patch.7295e4a728a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201730#discussion_r1026961115
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lerc/default.nix b/pkgs/development/libraries/lerc/default.nix
> @@ -1,22 +1,31 @@
> [...]
> -    hash = "sha256-QO5+ouQy5nOcAgvxMeBDoSBP+G3ClDjXipnkuSIDcP0=";
> +    hash = "sha256-IHY9QtNYsxPz/ksxRMZGHleT+/bawfTYNVRSTAuYQ7Y=";
>    };
>  
> +  patches = [
> +    # https://github.com/Esri/lerc/pull/227
> +    (fetchpatch {
> +      url = "https://github.com/Esri/lerc/commit/5462ca7f7dfb38c65e16f5abfd96873af177a0f8.patch";

```suggestion
      name = "use-cmake-install-full.patch";
      url = "https://github.com/Esri/lerc/commit/5462ca7f7dfb38c65e16f5abfd96873af177a0f8.patch";
```
