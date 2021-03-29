From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Mon, 29 Mar 2021 15:13:27 +0000
Message-ID: <117591.rc603379395@nixpkgs.nixlore.dev>
In-Reply-To: <117591.patch.1e1d29c2af64@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.patch.1e1d29c2af64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r603379395
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9608,7 +9608,8 @@ in
>  
>    ### SHELLS
>  
> -  runtimeShell = "${runtimeShellPackage}${runtimeShellPackage.shellPath}";
> +  runtimeShell = if stdenv.targetPlatform.isAndroid then "${androidRuntimeShellPackage}/ash" else "${runtimeShellPackage}${runtimeShellPackage.shellPath}";

```suggestion
  runtimeShell = if stdenv.targetPlatform.isAndroid
    then "${androidRuntimeShellPackage}/ash"
    else "${runtimeShellPackage}${runtimeShellPackage.shellPath}";
```
