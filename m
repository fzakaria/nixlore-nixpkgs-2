From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 12:01:55 +0000
Message-ID: <212328.rc1085203148@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085174699@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085174699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085203148
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/deps.nix b/pkgs/development/libraries/flutter-engine/deps.nix
> @@ -0,0 +1,735 @@
> [...]
> +    url = "https://${owner}.googlesource.com/${repo}.git";
> +    inherit rev sha256 fetchSubmodules;
> +  };
> +
> +  toolchainArch = if hostPlatform.isx86_64 then "amd64" else if hostPlatform.isAarch64 then "aarch64" else throws "Unsupported platform";
> +  ## Note: this must match Flutter Engine's DEPS file
> +in {
> +  "src/buildtools/linux-x64/clang" = fetchcipd {

flutter's clang_15 throws

> clang-15: error: unable to execute command: posix_spawn failed: No such file or directory

https://github.com/milahu/nixpkgs/tree/flutter-engine/init
