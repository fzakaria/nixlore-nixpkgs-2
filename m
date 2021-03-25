From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Thu, 25 Mar 2021 23:19:33 +0000
Message-ID: <117591.rc601899298@nixpkgs.nixlore.dev>
In-Reply-To: <117591.patch.1e1d29c2af64@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.patch.1e1d29c2af64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r601899298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bionic-prebuilt/default.nix b/pkgs/os-specific/linux/bionic-prebuilt/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +    echo copying kernel headers
> +    # copy the kernel headers
> +    cp -vr ${kernelHeaders}/include/*  $out/include/
> +    substituteInPlace $out/include/asm/sigcontext.h --replace "#ifdef CONFIG_64BIT" "#if 1"
> +    # copy the support headers
> +    mkdir -p $out/include/support/
> +    cp -vr ${ndk_support_headers}* $out/include/support/
> +    mkdir -p $out/include/android

```suggestion
```
