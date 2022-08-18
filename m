From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gcr:_3.41.0_=E2=86=92_3.41.1?=
Date: Thu, 18 Aug 2022 23:40:45 +0000
Message-ID: <187316.rc949684109@nixpkgs.nixlore.dev>
In-Reply-To: <187316.patch.eedf89041cc2@nixpkgs.nixlore.dev>
References: <187316@nixpkgs.nixlore.dev> <187316.patch.eedf89041cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187316#discussion_r949684109
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcr/default.nix b/pkgs/development/libraries/gcr/default.nix
> @@ -79,26 +70,35 @@ stdenv.mkDerivation rec {
> [...]
>    postPatch = ''
> -    patchShebangs build/ gcr/fixtures/
> +    patchShebangs gcr/fixtures/
>  
>      chmod +x meson_post_install.py
>      patchShebangs meson_post_install.py
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace meson_post_install.py --replace ".so" "${stdenv.hostPlatform.extensions.sharedLibrary}"

This isn't what @SuperSandro2000 was suggesting in https://github.com/NixOS/nixpkgs/pull/185707#discussion_r949522100. The `isDarwin` check is not needed.
