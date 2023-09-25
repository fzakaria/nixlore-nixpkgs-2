From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mold: wrap so it can find system libraries
Date: Mon, 25 Sep 2023 00:40:57 +0000
Message-ID: <257158.rc1335283523@nixpkgs.nixlore.dev>
In-Reply-To: <257158.patch.77bf1395d6c5@nixpkgs.nixlore.dev>
References: <257158@nixpkgs.nixlore.dev> <257158.patch.77bf1395d6c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257158#discussion_r1335283523
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19845,6 +19845,8 @@ with pkgs;
>    modd = callPackage ../development/tools/modd { };
>  
>    mold = callPackage ../development/tools/mold { };
> +  
> +  mold-unwrapped = callPackage ../development/tools/mold-unwrapped { };

Can be simplified to just

```suggestion
  mold = wrapBintoolsWith {
    bintools = mold-unwrapped;
    extraBuildCommands = ''
      wrap mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${mold-unwrapped}/bin/ld.mold
    '';
  };

  mold-unwrapped = callPackage ../development/tools/mold-unwrapped { };
```
