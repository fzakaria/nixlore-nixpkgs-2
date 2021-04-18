From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-git: init at 0.6.4
Date: Sun, 18 Apr 2021 08:22:30 +0000
Message-ID: <119642.rc615362418@nixpkgs.nixlore.dev>
In-Reply-To: <119642.rc615333705@nixpkgs.nixlore.dev>
References: <119642@nixpkgs.nixlore.dev> <119642.rc615333705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119642#discussion_r615362418
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/oh-my-git/default.nix b/pkgs/games/oh-my-git/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://ohmygit.org/";
> +    description = "An interactive Git learning game";
> +    license = with licenses; [ blueOak100 ];
> +    platforms   = [ "x86_64-linux" ];

Yeah, i tried to build `godot` under darwin a few minutes ago but it failes to find the header files for e.g. `AudioUnit` and so on. I added them the same way as e.g. in

https://github.com/NixOS/nixpkgs/blob/831e64bad4616a5be3281537c431087be2d372f8/pkgs/applications/video/jellyfin-media-player/default.nix#L61-L66

Will need to investigate that further.
