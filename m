From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxefmsynth: init at 1.3.5
Date: Tue, 16 Mar 2021 23:31:51 +0000
Message-ID: <108859.rc595609849@nixpkgs.nixlore.dev>
In-Reply-To: <108859.patch.b052255e34da@nixpkgs.nixlore.dev>
References: <108859@nixpkgs.nixlore.dev> <108859.patch.b052255e34da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108859#discussion_r595609849
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/oxefmsynth/default.nix b/pkgs/applications/audio/oxefmsynth/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +let
> +
> +  vst-sdk = stdenv.mkDerivation rec {
> +    name = "vstsdk3610_11_06_2018_build_37";
> +    src = requireFile {
> +      name = "${name}.zip";
> +      url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/vstsdk3610_11_06_2018_build_37.zip";

Aparently this cannot be downloaded automatically?

```
trace: Warning: `stdenv.lib` is deprecated and will be removed in the next release. Please use `lib` instead. For more information see https://github.com/NixOS/nixpkgs/issues/108938
these 4 derivations will be built:
  /nix/store/mza3b9ang78j06axzn9w83hrliq2rbmy-vstsdk3610_11_06_2018_build_37.zip.drv
  /nix/store/8apzlm7ksgaziwgjjcqxf6grk9cks9q4-vstsdk3610_11_06_2018_build_37.drv
  /nix/store/nwbspwi173fibnmdqxdpkdfq4hfnws73-oxefmsynth-1.3.5.drv
  /nix/store/iyxkazn05qzls3ca8izvz1smk7p3f8c3-review-shell.drv
building '/nix/store/mza3b9ang78j06axzn9w83hrliq2rbmy-vstsdk3610_11_06_2018_build_37.zip.drv'...


***
***
Unfortunately, we cannot download file vstsdk3610_11_06_2018_build_37.zip automatically.
Unfortunately, we cannot download file vstsdk3610_11_06_2018_build_37.zip automatically.
Please go to https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/vstsdk3610_11_06_2018_build_37.zip to download it yourself, and add it to the Nix store
Please go to https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/vstsdk3610_11_06_2018_build_37.zip to download it yourself, and add it to the Nix store
using either
using either
  nix-store --add-fixed sha256 vstsdk3610_11_06_2018_build_37.zip
  nix-store --add-fixed sha256 vstsdk3610_11_06_2018_build_37.zip
or
or
  nix-prefetch-url --type sha256 file:///path/to/vstsdk3610_11_06_2018_build_37.zip
  nix-prefetch-url --type sha256 file:///path/to/vstsdk3610_11_06_2018_build_37.zip


***
***


builder for '/nix/store/mza3b9ang78j06axzn9w83hrliq2rbmy-vstsdk3610_11_06_2018_build_37.zip.drv' failed with exit code 1
cannot build derivation '/nix/store/8apzlm7ksgaziwgjjcqxf6grk9cks9q4-vstsdk3610_11_06_2018_build_37.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nwbspwi173fibnmdqxdpkdfq4hfnws73-oxefmsynth-1.3.5.drv': 1 dependencies couldn't be built
```
