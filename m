From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeDarwinBundle: use binary wrapper
Date: Wed, 16 Aug 2023 12:42:32 +0000
Message-ID: <249268.rc1295837321@nixpkgs.nixlore.dev>
In-Reply-To: <249268.patch.66884a491200@nixpkgs.nixlore.dev>
References: <249268@nixpkgs.nixlore.dev> <249268.patch.66884a491200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249268#discussion_r1295837321
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix b/pkgs/build-support/make-darwin-bundle/write-darwin-bundle.nix
> @@ -17,23 +17,30 @@ in writeScriptBin "write-darwin-bundle" ''
> [...]
> -    readonly exec=$3
> +    readonly execName=''${3%% *} # Before the first space
> +    [[ $3 =~ " " ]] && readonly execArgs=''${3#* } # Everything after the first space
>      readonly icon=$4.icns
>      readonly squircle=''${5:-1}
>      readonly plist=$prefix/Applications/$name.app/Contents/Info.plist
> +    readonly binary="$prefix/bin/$execName"
> +    readonly bundleExecutable="$prefix/Applications/$name.app/Contents/MacOS/$name"

Quoting isn’t needed for variable definition.

```suggestion
    readonly binary=$prefix/bin/$execName
    readonly bundleExecutable=$prefix/Applications/$name.app/Contents/MacOS/$name
```
