From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_vulkan:_1.2.162.0_=E2=86=92_1.2.176.0?=
Date: Fri, 07 May 2021 17:52:54 +0000
Message-ID: <122061.rc628403676@nixpkgs.nixlore.dev>
In-Reply-To: <122061.patch.9392457a75f6@nixpkgs.nixlore.dev>
References: <122061@nixpkgs.nixlore.dev> <122061.patch.9392457a75f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122061#discussion_r628403676
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -1,23 +1,22 @@
> [...]
>      repo = "Vulkan-Loader";
>      rev = "sdk-${version}";
> -    sha256 = "0w9i2pliw4ccmjyfzff4i2f3hxwsfd54jg7ahv2v634qmx59bsbi";
> +    sha256 = "0b0gn4p1nz4m1lmfm8hf8xyw2fkk6c7iq6c9lg57i8z0l8crwa57";
>    };
>  
> -  nativeBuildInputs = [ pkg-config cmake ];
> -  buildInputs = [ python3 xlibsWrapper libxcb libXrandr libXext wayland ];

I replaced `xlibsWrapper` with `libX11` in these Vulkan projects. `xlibsWrapper` includes additional unnecessary dependencies. See: https://github.com/MetaDark/nixpkgs/blob/b392cbe6fca6e3760cba470d0865c2e6e30f824a/pkgs/top-level/all-packages.nix#L18133-L18139:
```nix
  # Avoid using this. It isn't really a wrapper anymore, but we keep the name.
  xlibsWrapper = callPackage ../development/libraries/xlibs-wrapper {
    packages = [
      freetype fontconfig xorg.xorgproto xorg.libX11 xorg.libXt
      xorg.libXft xorg.libXext xorg.libSM xorg.libICE
    ];
  };
```
