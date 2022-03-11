From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] make-darwin-bundle: Use actual bin output
Date: Fri, 11 Mar 2022 18:00:49 +0000
Message-ID: <163558.rc824950010@nixpkgs.nixlore.dev>
In-Reply-To: <163558.patch.57a9d4a360eb@nixpkgs.nixlore.dev>
References: <163558@nixpkgs.nixlore.dev> <163558.patch.57a9d4a360eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163558#discussion_r824950010
X-GitHub-Login: milahu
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
> +    mkdir -p "${!outputBin}/Applications/${name}.app/Contents/MacOS"

you must escape outputBin

see https://grep.app/search?q=outputBin&filter[repo][0]=NixOS/nixpkgs&filter[lang][0]=Nix&filter[path][0]=pkgs/
