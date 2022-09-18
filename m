From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] janet: build fixed on darwin
Date: Sun, 18 Sep 2022 00:39:19 +0000
Message-ID: <191721.rc973643537@nixpkgs.nixlore.dev>
In-Reply-To: <191721.patch.705a84219716@nixpkgs.nixlore.dev>
References: <191721@nixpkgs.nixlore.dev> <191721.patch.705a84219716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191721#discussion_r973643537
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
> @@ -29,7 +25,7 @@ stdenv.mkDerivation rec {
>    doInstallCheck = true;
>  
>    installCheckPhase = ''
> -    $out/bin/janet --help
> +    $out/bin/janet -e '(+ 1 2 3)'

`--help` is treated as an error and prints out `unknown flag --help` in hydra. Not sure how that passed in previous builds since it fails the build on my system.
