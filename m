From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ffmpeg-full: better support for cross-compilation to windows, add openh264
Date: Sun, 09 Jan 2022 06:08:22 +0000
Message-ID: <153863.rc780739141@nixpkgs.nixlore.dev>
In-Reply-To: <153863.patch.cedddfb41f2b@nixpkgs.nixlore.dev>
References: <153863@nixpkgs.nixlore.dev> <153863.patch.cedddfb41f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153863#discussion_r780739141
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openh264/default.nix b/pkgs/development/libraries/openh264/default.nix
> @@ -13,10 +13,16 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ nasm ];
>  
> +  buildInputs = if stdenv.hostPlatform.isWindows then [ windows.pthreads ] else [];

```suggestion
  buildInputs = lib.optional stdenv.hostPlatform.isWindows windows.pthreads;
```
