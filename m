From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxpmicro-mfgtools: add udev rules
Date: Sun, 21 Feb 2021 07:27:20 +0000
Message-ID: <113682.rc579764383@nixpkgs.nixlore.dev>
In-Reply-To: <113682.patch.5c51cf355940@nixpkgs.nixlore.dev>
References: <113682@nixpkgs.nixlore.dev> <113682.patch.5c51cf355940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113682#discussion_r579764383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/nxpmicro-mfgtools/default.nix b/pkgs/development/tools/misc/nxpmicro-mfgtools/default.nix
> @@ -25,6 +25,12 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = "echo ${version} > .tarball-version";
>  
> +  postInstall = ''
> +    $out/bin/uuu -udev > udev-rules 2>stderr.txt # rules printed by this invocation are static, they come from hardcoded configs in libuuu/config.cpp:48

```suggestion
    # rules printed by this invocation are static, they come from hardcoded configs in libuuu/config.cpp:48
    $out/bin/uuu -udev > udev-rules 2>stderr.txt
```
