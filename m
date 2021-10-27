From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] threema-desktop: init at 1.0.3
Date: Wed, 27 Oct 2021 19:57:55 +0000
Message-ID: <143194.rc737800051@nixpkgs.nixlore.dev>
In-Reply-To: <143194.rc737746784@nixpkgs.nixlore.dev>
References: <143194@nixpkgs.nixlore.dev> <143194.rc737746784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143194#discussion_r737800051
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/threema-desktop/default.nix b/pkgs/applications/networking/instant-messengers/threema-desktop/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    mv $out/share/applications/threema.desktop $out/share/applications/threema-desktop.desktop
> +    substituteInPlace $out/share/applications/threema-desktop.desktop \
> +      --replace 'Exec=threema' Exec=$out/bin/threema-desktop

That's fair. Removed the lines and edited the makeWrapper to match the desktop item call.
