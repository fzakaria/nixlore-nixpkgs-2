From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages_12.cudatoolkit: hotfix after switching to autoPatchelfHook
Date: Thu, 06 Apr 2023 19:02:55 +0000
Message-ID: <224986.rc1160155256@nixpkgs.nixlore.dev>
In-Reply-To: <224986.patch.b100b0a1cc11@nixpkgs.nixlore.dev>
References: <224986@nixpkgs.nixlore.dev> <224986.patch.b100b0a1cc11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224986#discussion_r1160155256
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -67,13 +72,21 @@ backendStdenv.mkDerivation rec {
> [...]
>    ] ++ lib.optionals (lib.versionOlder version "11") [
>      libsForQt5.wrapQtAppsHook
> +  ] ++ lib.optionals (lib.versionAtLeast version "11.8") [
> +    qt6Packages.wrapQtAppsHook
>    ];
> -  buildInputs = [
> +  buildInputs =
> +    lib.optionals (lib.versionOlder version "11") [

```suggestion
  buildInputs = lib.optionals (lib.versionOlder version "11") [
```
