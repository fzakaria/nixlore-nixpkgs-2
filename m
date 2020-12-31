From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: 0.43.0 -> 0.46.1
Date: Thu, 31 Dec 2020 03:22:09 +0000
Message-ID: <108016.rc550385886@nixpkgs.nixlore.dev>
In-Reply-To: <108016.patch.7002108e07d5@nixpkgs.nixlore.dev>
References: <108016@nixpkgs.nixlore.dev> <108016.patch.7002108e07d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108016#discussion_r550385886
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hover/default.nix b/pkgs/development/tools/hover/default.nix
> @@ -87,12 +87,13 @@ in
>  buildFHSUserEnv rec {
>    name = pname;
>    targetPkgs = pkgs: [
> +    binutils

Without it I would get the following error:

```
$ hover run
hover: Missing config: file hover.yaml not found: open go/hover.yaml: no such file or directory
hover: Downloading engine for platform linux-debug_unopt at version 5babba6c4d25fa237bbf755ab85c9a0c50b3c6ec...
Download completed in 1.58s
Download completed in 1.22s
hover: Failed to strip /home/thiagoko/.cache/hover/engine/linux-debug_unopt/libflutter_engine.so: exec: "strip": executable file not found in $PATH
```
