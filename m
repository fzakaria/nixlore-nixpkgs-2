From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpod: init at 0.4.1
Date: Thu, 26 Oct 2023 15:50:12 +0000
Message-ID: <251858.rc1373391841@nixpkgs.nixlore.dev>
In-Reply-To: <251858.patch.4f2a79293fdc@nixpkgs.nixlore.dev>
References: <251858@nixpkgs.nixlore.dev> <251858.patch.4f2a79293fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251858#discussion_r1373391841
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpod/default.nix b/pkgs/development/tools/devpod/default.nix
> @@ -0,0 +1,185 @@
> [...]
> +    rustPlatform.buildRustPackage {
> +      inherit version src;
> +      pname = "devpod-desktop";
> +
> +      sourceRoot = "${src.name}/desktop/src-tauri";
> +
> +      cargoLock = {
> +        lockFile = "${src}/desktop/src-tauri/Cargo.lock";

This looks like IFD, please vendor the file instead
