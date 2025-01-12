From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] potreeconverter: fixes and update
Date: Sun, 12 Jan 2025 21:43:57 +0000
Message-ID: <224470.rc1912543103@nixpkgs.nixlore.dev>
In-Reply-To: <224470.patch.c332cf0e1d95@nixpkgs.nixlore.dev>
References: <224470@nixpkgs.nixlore.dev> <224470.patch.c332cf0e1d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224470#discussion_r1912543103
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/potreeconverter/default.nix b/pkgs/applications/graphics/potreeconverter/default.nix
> @@ -29,8 +29,16 @@ stdenv.mkDerivation rec {
> [...]
> +    runHook prePatch
> +
>      substituteInPlace ./CMakeLists.txt \
>        --replace "find_package(TBB REQUIRED)" ""
> +
> +    # prevent inheriting permissions from /nix/store when copying
> +    substituteInPlace Converter/src/main.cpp --replace \
> +      'fs::copy(templateDir, pagedir, fs::copy_options::overwrite_existing | fs::copy_options::recursive)' 'string cmd = "cp --no-preserve=mode -r " + templateDir + " " + pagedir; system(cmd.c_str());'

@MatthewCroughan  I think there should be at least a comment indicating why with this `system()` invocation, shell injection is impossible. Is it guaranteed?
