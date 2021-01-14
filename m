From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre 4.23.0 -> 5.10.1
Date: Thu, 14 Jan 2021 09:27:49 +0000
Message-ID: <106550.rc557254035@nixpkgs.nixlore.dev>
In-Reply-To: <106550.rc557080639@nixpkgs.nixlore.dev>
References: <106550@nixpkgs.nixlore.dev> <106550.rc557080639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106550#discussion_r557254035
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -42,9 +43,20 @@ mkDerivation rec {
> [...]
> +      "\\\"WS_WIN\\\""
> +    else
> +      "\\\"WS_X11\\\"";
> +
>    prePatch = ''
> -    sed -i "/pyqt_sip_dir/ s:=.*:= '${pythonPackages.pyqt5}/share/sip/PyQt5':"  \
> -      setup/build_environment.py
> +    sed -i "s/\[tool.sip.project\]/[tool.sip.project]\nsip-include-dirs = [\"${escaped_pyqt5_dir}\/share\/sip\/PyQt5\"]/g" \

I'm not sure how to do that, the patch would be parametrized (e.g., by `pythonPackages.pyqt5`)
