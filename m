From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] steam: many fixes
Date: Tue, 22 Feb 2022 16:03:37 +0000
Message-ID: <157907.rc812105807@nixpkgs.nixlore.dev>
In-Reply-To: <157907.patch.d536e0a0eb54@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev> <157907.patch.d536e0a0eb54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907#discussion_r812105807
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
> @@ -93,6 +103,9 @@ let
>      paths = [ etcPkg ldconfig ] ++ basePkgs ++ targetPaths;
>      extraOutputsToInstall = [ "out" "lib" "bin" ] ++ extraOutputsToInstall;
>      ignoreCollisions = true;
> +    postBuild = ''
> +      ln -s $out/usr/bin/ldconfig $out/sbin/ldconfig

```suggestion
      ln -s $out/bin/ldconfig $out/sbin/ldconfig
```
