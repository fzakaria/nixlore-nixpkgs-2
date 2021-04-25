From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink: 1.6.0 -> 1.7.0
Date: Sun, 25 Apr 2021 02:32:58 +0000
Message-ID: <120570.rc619737477@nixpkgs.nixlore.dev>
In-Reply-To: <120570.patch.99b78565f9d1@nixpkgs.nixlore.dev>
References: <120570@nixpkgs.nixlore.dev> <120570.patch.99b78565f9d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120570#discussion_r619737477
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink/default.nix b/pkgs/development/tools/misc/stlink/default.nix
> @@ -9,23 +9,22 @@ let
> [...]
> +  postPatch = ''
> +    sed -i 's@/lib/udev/rules.d@$ENV{out}/lib/udev/rules.d@' CMakeLists.txt
>      sed -i 's@/etc/modprobe.d@$ENV{out}/etc/modprobe.d@' CMakeLists.txt
>    '';
>    preInstall = ''
> -    mkdir -p $out/etc/udev/rules.d
>      mkdir -p $out/etc/modprobe.d
>    '';

Rather than this postPatch/preInstall, can I suggest:

```nix
  cmakeFlags = [
    "-DSTLINK_MODPROBED_DIR=${placeholder "out"}/etc/modprobe.d"
    "-DSTLINK_UDEV_RULES_DIR=${placeholder "out"}/lib/udev/rules.d"
  ];
```
?
