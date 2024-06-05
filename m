From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix libdbusmenu on kde
Date: Wed, 05 Jun 2024 20:39:16 +0000
Message-ID: <210593.rc1628405543@nixpkgs.nixlore.dev>
In-Reply-To: <210593.patch.d40141c72740@nixpkgs.nixlore.dev>
References: <210593@nixpkgs.nixlore.dev> <210593.patch.d40141c72740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210593#discussion_r1628405543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -206,6 +207,9 @@ in
>  
>    preFixup = ''
>      gappsWrapperArgs+=(
> +        ${ # we cannot use runtimeDependencies otherwise libdbusmenu do not work on kde
> +          lib.optionalString stdenv.isLinux
> +          "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libdbusmenu ]}"}

```suggestion
      # we cannot use runtimeDependencies otherwise libdbusmenu do not work on kde
      ${lib.optionalString stdenv.isLinux "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libdbusmenu ]}"}
```
