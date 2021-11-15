From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: 0.16.2 -> 0.16.3
Date: Mon, 15 Nov 2021 16:38:27 +0000
Message-ID: <145754.rc749498308@nixpkgs.nixlore.dev>
In-Reply-To: <145754.patch.40e650fa3d1e@nixpkgs.nixlore.dev>
References: <145754@nixpkgs.nixlore.dev> <145754.patch.40e650fa3d1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145754#discussion_r749498308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/marktext/default.nix b/pkgs/applications/misc/marktext/default.nix
> @@ -28,8 +33,16 @@ appimageTools.wrapType2 rec {
>      p.xorg.libxkbfile
>    ];
>  
> -  # Strip version from binary name.
> -  extraInstallCommands = "mv $out/bin/${name} $out/bin/${pname}";
> +  extraInstallCommands = ''
> +    # Strip version from binary name.

```suggestion
    # rename binary to not contain version
```
striping a binary usually means something else.
