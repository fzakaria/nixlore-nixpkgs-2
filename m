From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.24.4 -> 0.25.0
Date: Wed, 27 Apr 2022 12:31:50 +0000
Message-ID: <170545.rc859740804@nixpkgs.nixlore.dev>
In-Reply-To: <170545.patch.41d4a1696165@nixpkgs.nixlore.dev>
References: <170545@nixpkgs.nixlore.dev> <170545.patch.41d4a1696165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170545#discussion_r859740804
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -182,6 +163,14 @@ buildPythonApplication rec {
>      runHook postInstall
>    '';
>  
> +  # Patch shebangs that Nix can't automatically patch
> +  preFixup = ''
> +    substituteInPlace $out/Applications/kitty.app/Contents/Resources/kitty/shell-integration/ssh/askpass.py \

This should be darwin only
