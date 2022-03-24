From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-darwin-bundle: Use output bin
Date: Thu, 24 Mar 2022 18:49:02 +0000
Message-ID: <165111.rc834624541@nixpkgs.nixlore.dev>
In-Reply-To: <165111.rc834598798@nixpkgs.nixlore.dev>
References: <165111@nixpkgs.nixlore.dev> <165111.rc834598798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165111#discussion_r834624541
X-GitHub-Login: toonn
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

It's an indirect reference, the value of the variable is expanded as if it was passed in `${}`. [Fourth paragraph in this section of the Bash reference](https://www.gnu.org/software/bash/manual/bash.html#Shell-Parameter-Expansion). I didn't know about it either, thank you @vcunat IIRC :heart:
