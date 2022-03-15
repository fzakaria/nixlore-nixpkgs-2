From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-tour: refactor, add desktop entry, 0.0.1 -> unstable-2022-01-03
Date: Tue, 15 Mar 2022 16:17:51 +0000
Message-ID: <163575.rc827166968@nixpkgs.nixlore.dev>
In-Reply-To: <163575.patch.1b9bb6909a44@nixpkgs.nixlore.dev>
References: <163575@nixpkgs.nixlore.dev> <163575.patch.1b9bb6909a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163575#discussion_r827166968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nix-tour/default.nix b/pkgs/applications/misc/nix-tour/default.nix
> @@ -1,34 +1,46 @@
> [...]
> +    install -d $out/bin $out/share/${pname}
> +    cp -R * $out/share/${pname}
> +
> +    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
> +      --add-flags $out/share/${pname}/electron-main.js
>    '';
>  
> +  desktopItems = [

Missing copyDesktopItems in nativeBuildInputs.
