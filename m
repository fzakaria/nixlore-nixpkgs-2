From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsd: 0.20.1 -> 0.21.0
Date: Sun, 16 Jan 2022 11:16:09 +0000
Message-ID: <155205.rc785425899@nixpkgs.nixlore.dev>
In-Reply-To: <155205.patch.65b77d8aaa1b@nixpkgs.nixlore.dev>
References: <155205@nixpkgs.nixlore.dev> <155205.patch.65b77d8aaa1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155205#discussion_r785425899
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lsd/default.nix b/pkgs/tools/misc/lsd/default.nix
> @@ -25,18 +27,9 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> -  doInstallCheck = true;
> -  installCheckPhase = ''
> -    runHook preInstallCheck
> -
> -    testFile=$(mktemp /tmp/lsd-test.XXXX)
> -    echo 'abc' > $testFile
> -    $out/bin/lsd --classic --blocks "size,name" -l $testFile | grep "4 B $testFile"

Broken as the output changed slightly.
