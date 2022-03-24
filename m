From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-darwin-bundle: Use output bin
Date: Thu, 24 Mar 2022 18:16:32 +0000
Message-ID: <165111.rc834598798@nixpkgs.nixlore.dev>
In-Reply-To: <165111.patch.783eaf998092@nixpkgs.nixlore.dev>
References: <165111@nixpkgs.nixlore.dev> <165111.patch.783eaf998092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165111#discussion_r834598798
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-bundle/default.nix b/pkgs/build-support/make-darwin-bundle/default.nix
> @@ -12,14 +12,14 @@
>  
>  writeShellScript "make-darwin-bundle-${name}" (''
>    function makeDarwinBundlePhase() {
> -    mkdir -p "$out/Applications/${name}.app/Contents/MacOS"
> -    mkdir -p "$out/Applications/${name}.app/Contents/Resources"
> +    mkdir -p "''${!outputBin}/Applications/${name}.app/Contents/MacOS"

Out of interest, what is the above syntax?  I've not seen that before.
