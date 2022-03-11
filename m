From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkterm: init at 1.1.1
Date: Fri, 11 Mar 2022 13:42:11 +0000
Message-ID: <163581.rc824722733@nixpkgs.nixlore.dev>
In-Reply-To: <163581.rc824096853@nixpkgs.nixlore.dev>
References: <163581@nixpkgs.nixlore.dev> <163581.rc824096853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163581#discussion_r824722733
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gtkterm/default.nix b/pkgs/tools/misc/gtkterm/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "Jeija";
> +    repo = "gtkterm";
> +    rev = "${version}";
> +    sha256 = "0s2cx8w1n8d37pl80gll5h6dyvbqrfcam8l4wmvnqqww9jml6577";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson ninja pkg-config

I'm actually on i3 as well, i3-gaps to be specific. Looking at the wrapper `wrapGAppsHook` produces it sets a few env vars, most notably here the line `XDG_DATA_DIRS='/nix/store/...-gtk+3-3.24.31/share/gsettings-schemas/gtk+3-3.24.31'$XDG_DATA_DIRS` which I think fixes the issue. My best guess is that you have those set in your environment already, perhaps GTK is enabled system-wide? Either way, now works perfectly for me as well :)
