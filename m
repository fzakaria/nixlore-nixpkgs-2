From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.mpvacious: init at 0.12
Date: Sat, 16 Jan 2021 16:36:56 +0000
Message-ID: <109545.rc558954411@nixpkgs.nixlore.dev>
In-Reply-To: <109545.patch.6960160acb50@nixpkgs.nixlore.dev>
References: <109545@nixpkgs.nixlore.dev> <109545.patch.6960160acb50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109545#discussion_r558954411
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpvacious.nix b/pkgs/applications/video/mpv/scripts/mpvacious.nix
> @@ -0,0 +1,34 @@
> [...]
> +      --replace "'curl'" "'${curl}/bin/curl'" \
> +      --replace "xclip" "${xclip}/bin/xclip"
> +  '';
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/share/mpv/scripts

don't forget to run the hooks `runHook preInstall` / postInstall
