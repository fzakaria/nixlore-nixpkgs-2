From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-hypervisor-firmware: fix build
Date: Mon, 24 Apr 2023 22:43:53 +0000
Message-ID: <228038.rc1175842664@nixpkgs.nixlore.dev>
In-Reply-To: <228038.patch.6125152d7c33@nixpkgs.nixlore.dev>
References: <228038@nixpkgs.nixlore.dev> <228038.patch.6125152d7c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228038#discussion_r1175842664
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo-auditable-cargo-wrapper.nix b/pkgs/development/compilers/rust/cargo-auditable-cargo-wrapper.nix
> @@ -1,6 +1,7 @@
> -{ lib, writeShellScriptBin, cargo, cargo-auditable }:
> +{ lib, buildPackages, writeScriptBin, cargo, cargo-auditable }:
>  
> -(writeShellScriptBin "cargo" ''
> +(writeScriptBin "cargo" ''
> +  #!${buildPackages.runtimeShell} -e

this should be fixed in https://github.com/NixOS/nixpkgs/pull/227984
