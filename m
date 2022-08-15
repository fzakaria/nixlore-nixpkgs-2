From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: 3.3.10 -> 4.0.1
Date: Mon, 15 Aug 2022 07:31:29 +0000
Message-ID: <186108.rc945485779@nixpkgs.nixlore.dev>
In-Reply-To: <186108.rc945443030@nixpkgs.nixlore.dev>
References: <186108@nixpkgs.nixlore.dev> <186108.rc945443030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186108#discussion_r945485779
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
> @@ -20,6 +24,20 @@ stdenv.mkDerivation rec {
> [...]
> +           head -n 1 | awk -F"*" '{print$2}' |
> +           sed -e 's/^ *//' |
> +           sed 's/Label: //g' |
> +           tr -d '\n')
> +    softwareupdate -i "$PROD" --verbose
> +    /usr/bin/make install
> +  '';
> +

I understand the issue, but if a package needs an up-to-date macOS SDK, I don't think you'll have any luck trying to build it. There is `darwin.apple_sdk_11_0.callPackage` that it is used by a few packages, but not newer.

But if your problem is related to the command line tools, you may be able to solve it by passing a different `stdenv` with:

```
      stdenv = if stdenv.cc.isClang then llvmPackages_XX.stdenv else stdenv;
```

Selecting a proper `llvmPackages_XX`.

There are a few examples, you have to change the attribute definition in `all-packages.nix`.
