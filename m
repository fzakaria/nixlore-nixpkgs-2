From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add aarch64 linux Intellij IDEA
Date: Wed, 13 Sep 2023 23:22:04 +0000
Message-ID: <250167.rc1325163760@nixpkgs.nixlore.dev>
In-Reply-To: <250167.patch.14018c016300@nixpkgs.nixlore.dev>
References: <250167@nixpkgs.nixlore.dev> <250167.patch.14018c016300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250167#discussion_r1325163760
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

Same issue as https://github.com/NixOS/nixpkgs/pull/250152#discussion_r1315174953, can't use builtins.currentSystem
