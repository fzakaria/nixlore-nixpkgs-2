From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonup-qt: init at 2.7.4
Date: Sat, 05 Nov 2022 20:59:05 +0000
Message-ID: <199294.rc1014726298@nixpkgs.nixlore.dev>
In-Reply-To: <199294.patch.75fae935dc08@nixpkgs.nixlore.dev>
References: <199294@nixpkgs.nixlore.dev> <199294.patch.75fae935dc08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199294#discussion_r1014726298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29189,6 +29189,8 @@ with pkgs;
>  
>    pixinsight = libsForQt5.callPackage ../applications/graphics/pixinsight { };
>  
> +  protonup-qt-bin = python3Packages.callPackage ../applications/misc/protonup-qt { };

```suggestion
  protonup-qt = python3Packages.callPackage ../applications/misc/protonup-qt { };
```
We don't need a bin prefix because we don't need both variants in nixpkgs and the package manager does not need to parse this.

Also please set meta.sourceProvenance to binaryNativeCode.
