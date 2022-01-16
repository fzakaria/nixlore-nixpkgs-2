From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] bespokesynth: 1.0 -> 1.1.0. Fixing issues with file loading
Date: Sun, 16 Jan 2022 23:18:08 +0000
Message-ID: <144708.rc785541678@nixpkgs.nixlore.dev>
In-Reply-To: <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev> <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708#discussion_r785541678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -1,45 +1,23 @@
> [...]
> -
>    # equal to vst-sdk in ../oxefmsynth/default.nix
>    vst-sdk = stdenv.mkDerivation rec {
>      name = "vstsdk3610_11_06_2018_build_37";
>      src = fetchzip {
> -      url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/${name}.zip";
> +      url =
> +        "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/${name}.zip";

```suggestion
      url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/${name}.zip";
```

please revert all similar changes done by nix-fmt.
