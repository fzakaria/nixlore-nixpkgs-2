From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ociTools: various improvements
Date: Tue, 13 Jul 2021 01:15:19 +0000
Message-ID: <130061.rc668357281@nixpkgs.nixlore.dev>
In-Reply-To: <130061.patch.e196e5c429ea@nixpkgs.nixlore.dev>
References: <130061@nixpkgs.nixlore.dev> <130061.patch.e196e5c429ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130061#discussion_r668357281
X-GitHub-Login: mikroskeem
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

I am pretty sure that there's better way...
