From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Add arm64-darwin support
Date: Sun, 11 Jul 2021 22:11:43 +0000
Message-ID: <129969.rc667542242@nixpkgs.nixlore.dev>
In-Reply-To: <129969.patch.7f8828230fa1@nixpkgs.nixlore.dev>
References: <129969@nixpkgs.nixlore.dev> <129969.patch.7f8828230fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129969#discussion_r667542242
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -7,15 +7,17 @@ let
> [...]
> -  archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
> +  archive_fmt = if stdenv.isDarwin then "zip" else "tar.gz";
>  
>    sha256 = {
>      x86_64-linux = "06as63444m2036vk4180dfpavmp9l07qc1jfc4gg86j0apdxr6sh";
>      x86_64-darwin = "0dxchqwk3flv2cr542y1l7c06lak9zzj09f2kljsan6gs6zbls2b";
>      aarch64-linux = "0pdbganyc59mll3232b26cc6fi8a8kpvjm5qky4qr4pk4jsj2r6q";
> +    aarch64-darwin = "00pax1hakj5l21j7fm1b05s8kkfnbvgfs9h7f27ad379n6482gxl";

We should prob also add this to nixpkgs/pkgs/applications/editors/vscode/update-vscode.sh. I'll create a PR
