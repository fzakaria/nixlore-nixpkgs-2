From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3pystatus: 2019-06-10 -> 2020-07-14; fix desktop notifications
Date: Tue, 16 Jun 2020 07:27:47 +0000
Message-ID: <90456.rc440640950@nixpkgs.nixlore.dev>
In-Reply-To: <90456.rc440578084@nixpkgs.nixlore.dev>
References: <90456@nixpkgs.nixlore.dev> <90456.rc440578084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90456#discussion_r440640950
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/pystatus.nix b/pkgs/applications/window-managers/i3/pystatus.nix
> @@ -1,30 +1,46 @@
> [...]
> +  postConfigure = ''
> +    makeWrapperArgs+=("--set" "GI_TYPELIB_PATH" "$GI_TYPELIB_PATH")
> +  '';
> +
> +  buildInputs = [ libpulseaudio libnotify gobject-introspection ];
>  
>    postInstall = ''
>      makeWrapper ${python3Packages.python.interpreter} $out/bin/${pname}-python-interpreter \

I tried that however `i3pystatus` does not allow to import modules from the same directory i.e.: https://github.com/Mic92/dotfiles/blob/master/home/.i3/i3status_bottom.py#L7 and https://github.com/Mic92/dotfiles/blob/master/home/.i3/color.py
