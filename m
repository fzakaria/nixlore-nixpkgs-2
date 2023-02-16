From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Thu, 16 Feb 2023 02:54:04 +0000
Message-ID: <212712.rc1107952733@nixpkgs.nixlore.dev>
In-Reply-To: <212712.patch.c7e43a6aabf6@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev> <212712.patch.c7e43a6aabf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#discussion_r1107952733
X-GitHub-Login: dotlambda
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

```suggestion
  npmBuildFlags = [
    "--workspace" "apps/desktop"
  ];
```
