From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3pystatus: 2019-06-10 -> 2020-07-14; fix desktop notifications
Date: Tue, 16 Jun 2020 04:23:54 +0000
Message-ID: <90456.rc440578084@nixpkgs.nixlore.dev>
In-Reply-To: <90456.patch.5360dec935e2@nixpkgs.nixlore.dev>
References: <90456@nixpkgs.nixlore.dev> <90456.patch.5360dec935e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90456#discussion_r440578084
X-GitHub-Login: igsha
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

This is not needed any more https://github.com/enkore/i3pystatus/pull/400. Please, remove `postInstall` section
