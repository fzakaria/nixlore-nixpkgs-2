From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/no-x-libs: add gst-plugins-bad, gst-plugins-rs
Date: Tue, 23 May 2023 23:14:39 +0000
Message-ID: <231891.rc1203137885@nixpkgs.nixlore.dev>
In-Reply-To: <231891.patch.5dc3bb5e1426@nixpkgs.nixlore.dev>
References: <231891@nixpkgs.nixlore.dev> <231891.patch.5dc3bb5e1426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231891#discussion_r1203137885
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -297,10 +299,11 @@ stdenv.mkDerivation rec {
>      "-Ddoc=disabled" # needs gstcuda to be enabled which is Linux-only
>      "-Dnvcodec=disabled" # Linux-only
>      "-Dva=disabled" # see comment on `libva` in `buildInputs`
> +  ] ++ lib.optionals (stdenv.isDarwin || !guiSupport) [
> +    "-Ddirectfb=disabled"

```suggestion
  ] ++ lib.optionals (!stdenv.isLinux || !guiSupport) [
    "-Ddirectfb=disabled"
```

Should be conditional on `stdenv.isLinux` to match the earlier `buildInput` conditional
