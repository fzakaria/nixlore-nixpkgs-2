From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JetBrains JECF aarch64 linux
Date: Mon, 04 Sep 2023 19:33:53 +0000
Message-ID: <250152.rc1315174953@nixpkgs.nixlore.dev>
In-Reply-To: <250152.patch.14018c016300@nixpkgs.nixlore.dev>
References: <250152@nixpkgs.nixlore.dev> <250152.patch.14018c016300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250152#discussion_r1315174953
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
> @@ -73,6 +73,25 @@ let rpath = lib.makeLibraryPath [
> [...]
> +    clang_format_version = "dd736afb28430c9782750fc0fd5f0ed497399263";
> +    clang_format_sha256 = "sha256-4H6FVO9jdZtxH40CSfS+4VESAHgYgYxfCBFSMHdT0hE=";
> +    cef_platform = "linuxarm64";
> +    cef_sha256 = "sha256-gCDIfWsysXE8lHn7H+YM3Jag+mdbWwTQpJf0GKdXEVs=";
> +  };
> +};
> +
> +cef_platform = lookupTable.${builtins.currentSystem}.cef_platform;

Can't use `builtins.currentSystem` in pure contexts like flakes.

`stdenv.system` instead?
