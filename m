From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSUserEnv: add version arg
Date: Thu, 02 Mar 2023 12:43:12 +0000
Message-ID: <219091.rc1123039506@nixpkgs.nixlore.dev>
In-Reply-To: <219091.patch.81d23b8d3a02@nixpkgs.nixlore.dev>
References: <219091@nixpkgs.nixlore.dev> <219091.patch.81d23b8d3a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219091#discussion_r1123039506
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
> @@ -192,7 +194,11 @@ let
>  
>    bin = writeShellScriptBin name (bwrapCmd { initArgs = ''"$@"''; });
>  
> -in runCommandLocal name {
> +  versionStr = lib.optionalString (! isNull version) ("-" + version);

```suggestion
  versionStr = lib.optionalString (version != null) ("-" + version);
```
