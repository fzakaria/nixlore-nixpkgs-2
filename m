From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnvme: add withDocs
Date: Mon, 28 Aug 2023 19:27:24 +0000
Message-ID: <246649.rc1307818587@nixpkgs.nixlore.dev>
In-Reply-To: <246649.patch.3901f0c853ae@nixpkgs.nixlore.dev>
References: <246649@nixpkgs.nixlore.dev> <246649.patch.3901f0c853ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246649#discussion_r1307818587
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libnvme/default.nix b/pkgs/os-specific/linux/libnvme/default.nix
> @@ -51,7 +53,7 @@ stdenv.mkDerivation rec {
>  
>    mesonFlags = [
>      "-Ddocs=man"
> -    "-Ddocs-build=true"
> +    (lib.mesonBool "docs-build" withDocs)

If in the future the docs are enabled by default, then this will still work.
