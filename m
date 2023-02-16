From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Thu, 16 Feb 2023 03:02:45 +0000
Message-ID: <212712.rc1107956652@nixpkgs.nixlore.dev>
In-Reply-To: <212712.rc1107952733@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev> <212712.rc1107952733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#discussion_r1107956652
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -1,73 +1,139 @@
> [...]
> -  nativeBuildInputs = [ dpkg makeWrapper autoPatchelfHook wrapGAppsHook ];
> +buildNpmPackage' {
> +  pname = "bitwarden-desktop";
> +  inherit src version patches;
>  
> -  buildInputs = [ libsecret libxshmfence ] ++ atomEnv.packages;
> +  makeCacheWritable = true;
> +  npmBuildFlags = "--workspace apps/desktop";

Amended, thanks!
