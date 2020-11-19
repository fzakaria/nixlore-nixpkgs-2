From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-move-transition: init at 2.0.2
Date: Thu, 19 Nov 2020 20:43:37 +0000
Message-ID: <104104.rc527185740@nixpkgs.nixlore.dev>
In-Reply-To: <104104.patch.161a78037bd5@nixpkgs.nixlore.dev>
References: <104104@nixpkgs.nixlore.dev> <104104.patch.161a78037bd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104104#discussion_r527185740
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/obs-move-transition.nix b/pkgs/applications/video/obs-studio/obs-move-transition.nix
> @@ -0,0 +1,66 @@
> [...]
> +    ln -s $out/lib/obs-plugins/move-transition.so $out/share/obs/obs-plugins/move-transition/${pluginPath}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Plugin for OBS Studio to move source to a new position during scene transition";
> +    homepage = "https://github.com/exeldro/obs-move-transition";
> +    maintainers = with maintainers; [ starcraft66 ];
> +    license = licenses.gpl2;

Please use the precise attributes `gpl2Only` or `gpl2Plus`. But the license is unclear: https://github.com/exeldro/obs-move-transition/blob/master/easing.c#L7-L10

Maybe ask upstream for clarification ?
