From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vokoscreen-ng: 3.0.8 -> 3.5.0
Date: Mon, 06 Mar 2023 13:42:03 +0000
Message-ID: <219070.rc1126429986@nixpkgs.nixlore.dev>
In-Reply-To: <219070.patch.66d76e262cd9@nixpkgs.nixlore.dev>
References: <219070@nixpkgs.nixlore.dev> <219070.patch.66d76e262cd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219070#discussion_r1126429986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vokoscreen-ng/default.nix b/pkgs/applications/video/vokoscreen-ng/default.nix
> @@ -57,7 +53,12 @@ mkDerivation rec {
> [...]
>  
>    postInstall = ''
> +    mkdir -p $out/bin $out/share/applications $out/share/icons
> +    cp ./vokoscreenNG $out/bin/
> +    cp ./src/applications/vokoscreenNG.desktop $out/share/applications/
> +    cp ./src/applications/vokoscreenNG.png $out/share/icons/
>      qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
> +    wrapQtApp $out/bin/vokoscreenNG

Is this now double wrapping?
