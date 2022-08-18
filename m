From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangal: init at version 3.10.0
Date: Thu, 18 Aug 2022 21:14:11 +0000
Message-ID: <178002.rc949607793@nixpkgs.nixlore.dev>
In-Reply-To: <178002.rc948423333@nixpkgs.nixlore.dev>
References: <178002@nixpkgs.nixlore.dev> <178002.rc948423333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178002#discussion_r949607793
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mangal/default.nix b/pkgs/applications/misc/mangal/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  vendorSha256 = "sha256-PrslSjWkiLJiHnJFuIz2+RU7S446ahcf31nQ6GYfAhU=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

Basically I don't know if the cross-compiling build environment also includes by default qemu to run the target application.
If it doesn't then your change is necessary to not break cross compilation. If it does, then it would just work.
In my case qemu is enabled in NixOS using `boot.binfmt.emulatedSystems = [ "armv7l-linux" "aarch64-linux" ];` in my config and the binary can be executed during the build and even after.
