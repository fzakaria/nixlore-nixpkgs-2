From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebank: 5.5.6 -> 5.6.3
Date: Thu, 29 Jun 2023 08:07:47 +0000
Message-ID: <239582.rc1246275628@nixpkgs.nixlore.dev>
In-Reply-To: <239582.rc1242590871@nixpkgs.nixlore.dev>
References: <239582@nixpkgs.nixlore.dev> <239582.rc1242590871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239582#discussion_r1246275628
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/homebank/default.nix b/pkgs/applications/office/homebank/default.nix
> @@ -3,12 +3,11 @@
> [...]
>    pname = "homebank";
> -  version = "5.5.6";
> +  version = "5.6.3";
>    src = fetchurl {
> -    url = "http://homebank.free.fr/public/homebank-${version}.tar.gz";
> -    sha256 = "sha256-Rg6OjHLkwVIDnXqzqPXA8DxqSdrh2T6V/gLBND8vx9o=";
> +    url = "http://homebank.free.fr/public/sources/homebank-${version}.tar.gz";
> +    sha256 = "419475f564bbd9be7f4101b1197ce53ea21e8374bcf0505391406317ed823828";

To use `hash`:

1. Replace `sha256 = "sha256-Rg6OjHLkwVIDnXqzqPXA8DxqSdrh2T6V/gLBND8vx9o=";` with `hash = "";`
2. Run `nix build .#homebank`
3. During the build, it will fail, but the hash will be displayed in the console
4. Copy paste that hash in place of the empty hash: `hash = "<hash-here>";`

Job done!
