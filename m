From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 17:59:15 +0000
Message-ID: <118269.rc605846178@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.f8f5ae544b47@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.f8f5ae544b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r605846178
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/afuse/default.nix b/pkgs/os-specific/linux/afuse/default.nix
> @@ -11,11 +11,18 @@ stdenv.mkDerivation {
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
>    buildInputs = [ fuse ];
>  
> +  postPatch = ''
> +    # Fix the build on macOS with macFUSE installed
> +    substituteInPlace configure.ac --replace \
> +      'export PKG_CONFIG_PATH=/usr/local/lib/pkgconfig:$PKG_CONFIG_PATH' \

I'm speculating that Nix is reading `/usr/local/lib/pkgconfig/fuse.pc` at configure time, but luckily(?) fails to read the headers in `/usr/local/include`. Patching `configure.ac` not to add `/usr/local/lib/pkgconfig` to `PKG_CONFIG_PATH` is easy, so not a big deal IMO.
