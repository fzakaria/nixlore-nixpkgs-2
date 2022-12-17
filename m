From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tally: 1.0.18 -> 1.0.19
Date: Sat, 17 Dec 2022 20:31:27 +0000
Message-ID: <206591.rc1051480117@nixpkgs.nixlore.dev>
In-Reply-To: <206591.patch.88443fe03323@nixpkgs.nixlore.dev>
References: <206591@nixpkgs.nixlore.dev> <206591.patch.88443fe03323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206591#discussion_r1051480117
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-tally/default.nix b/pkgs/development/tools/rust/cargo-tally/default.nix
> @@ -2,14 +2,14 @@
> [...]
> -    sha256 = "sha256-BlWPdZb85XaTGV6ZE3XRVKHJyXimfrezhRyqJVmCFMY=";
> +    sha256 = "sha256-TlHb974Dtmz5qW+4L3BE6GQ3SbkwtIrZxE6FpJrgNdY=";
>    };
>  
> -  cargoSha256 = "sha256-1qtlsItLP8MdxebgktzTr3R4Kq+PBIAiHGaikbQ796E=";
> +  cargoSha256 = "sha256-np1rln9tD+J4s410/Pv4/eKAxyzK8qtLoON86JR1T94=";
>  
>    buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk_11_0.frameworks; [

Not related to this bump, but wouldn't this blow up on x86_64-darwin since you don't use the 11.0 SDK anywhere else (as in, you just use these frameworks from it)?

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
```
