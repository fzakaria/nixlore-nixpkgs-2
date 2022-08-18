From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryujinx: Add dependencies for the Avalonia UI
Date: Thu, 18 Aug 2022 18:21:38 +0000
Message-ID: <187070.rc949458029@nixpkgs.nixlore.dev>
In-Reply-To: <187070.patch.6247b00637c9@nixpkgs.nixlore.dev>
References: <187070@nixpkgs.nixlore.dev> <187070.patch.6247b00637c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187070#discussion_r949458029
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ryujinx/default.nix b/pkgs/applications/emulators/ryujinx/default.nix
> @@ -56,12 +64,27 @@ buildDotnetModule rec {
> [...]
>    ];
>  
>    patches = [
>      ./appdir.patch # Ryujinx attempts to write to the nix store. This patch redirects it to "~/.config/Ryujinx" on Linux.
>    ];
>  
> +  makeWrapperArgs = [
> +    "--set GDK_BACKEND x11"

It might be implied what this does already, but linking upstream issues cant hurt :)
```suggestion
    # Without this Ryujinx fails to start on wayland. See https://github.com/Ryujinx/Ryujinx/issues/2714
    "--set GDK_BACKEND x11"
```
