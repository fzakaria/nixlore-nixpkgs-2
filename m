From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partitionmanager: Wrap once
Date: Mon, 30 May 2022 08:02:02 +0000
Message-ID: <175380.rc884534346@nixpkgs.nixlore.dev>
In-Reply-To: <175380.patch.475b2f124402@nixpkgs.nixlore.dev>
References: <175380@nixpkgs.nixlore.dev> <175380.patch.475b2f124402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175380#discussion_r884534346
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/partition-manager/default.nix b/pkgs/tools/misc/partition-manager/default.nix
> @@ -48,13 +48,16 @@ in mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ extra-cmake-modules kdoctools wrapGAppsHook wrapQtAppsHook makeWrapper ];
> +  nativeBuildInputs = [ extra-cmake-modules kdoctools wrapGAppsHook ];
>  
>    propagatedBuildInputs = [ kconfig kcrash kinit kpmcore polkit-qt ];
>  
> +  dontWrapGApps = true;
>    postFixup = ''

```suggestion
  preFixup = ''
```

Otherwise the wrapper args are never applied.
