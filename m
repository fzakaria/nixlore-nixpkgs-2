From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Fri, 09 Apr 2021 04:01:39 +0000
Message-ID: <117591.rc610328423@nixpkgs.nixlore.dev>
In-Reply-To: <117591.rc603379395@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.rc603379395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r610328423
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

It also would be much better to leave it as bash if at all possible. This will break a lot of things.
