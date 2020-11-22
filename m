From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hidapi: Fix compilation on darwin
Date: Sun, 22 Nov 2020 10:35:07 +0000
Message-ID: <104565.rc528315205@nixpkgs.nixlore.dev>
In-Reply-To: <104565.patch.348a86a7239f@nixpkgs.nixlore.dev>
References: <104565@nixpkgs.nixlore.dev> <104565.patch.348a86a7239f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104565#discussion_r528315205
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hidapi/default.nix b/pkgs/development/python-modules/hidapi/default.nix
> @@ -11,7 +11,7 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs =
>      stdenv.lib.optionals stdenv.isLinux [ libusb1 udev ] ++
> -    stdenv.lib.optionals stdenv.isDarwin [ darwin.IOKit darwin.apple_sdk.frameworks.CoreFoundation ] ++
> +    stdenv.lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ darwin.IOKit AppKit CoreFoundation ]) ++

Drop extra `darwin.`, let's sort alphabetically

```suggestion
    stdenv.lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ AppKit CoreFoundation IOKit ]) ++
```
