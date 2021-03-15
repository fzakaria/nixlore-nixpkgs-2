From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambootracker: fix executable on Darwin
Date: Mon, 15 Mar 2021 08:32:40 +0000
Message-ID: <116338.rc594135585@nixpkgs.nixlore.dev>
In-Reply-To: <116338.patch.62d2e5d61eed@nixpkgs.nixlore.dev>
References: <116338@nixpkgs.nixlore.dev> <116338.patch.62d2e5d61eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116338#discussion_r594135585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bambootracker/default.nix b/pkgs/applications/audio/bambootracker/default.nix
> @@ -39,6 +40,14 @@ mkDerivation rec {
>  
>    postConfigure = "make qmake_all";
>  
> +  # installs app bundle on darwin, re-extract the binary
> +  # wrapQtAppsHook fails to wrap mach-o binaries, manually call wrapper (https://github.com/NixOS/nixpkgs/issues/102044)
> +  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mv $out/bin/BambooTracker{.app/Contents/MacOS/BambooTracker,}
> +    rm -rf $out/bin/BambooTracker.app

```suggestion
    rm -r $out/bin/BambooTracker.app
```
