From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ociTools: various improvements
Date: Tue, 13 Jul 2021 11:23:57 +0000
Message-ID: <130061.rc668671105@nixpkgs.nixlore.dev>
In-Reply-To: <130061.rc668357281@nixpkgs.nixlore.dev>
References: <130061@nixpkgs.nixlore.dev> <130061.rc668357281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130061#discussion_r668671105
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/oci-tools/default.nix b/pkgs/build-support/oci-tools/default.nix
> @@ -1,12 +1,18 @@
>  { lib, writeText, runCommand, writeReferencesToFile }:
>  
> +let
> +  currentSystemSplit = lib.splitString "-" builtins.currentSystem;
> +  currentOS = lib.last currentSystemSplit;
> +  currentArch = lib.head currentSystemSplit;
> +in

Avoid `builtins.currentSystem`. A drop-in is `hostPlatform.system`, but you probably want something like `hostPlatform.parsed.cpu.name` and `hostPlatform.parsed.kernel.name`.

Seems to match at least for x86-64 and for linux, but I don't know what format `buildContainer` really needs.
