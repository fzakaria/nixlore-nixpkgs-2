From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher-ce: init at 1.4.5
Date: Sun, 30 Apr 2023 17:20:46 +0000
Message-ID: <229146.rc1181265581@nixpkgs.nixlore.dev>
In-Reply-To: <229146.rc1181264613@nixpkgs.nixlore.dev>
References: <229146@nixpkgs.nixlore.dev> <229146.rc1181264613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229146#discussion_r1181265581
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/marble-marcher-ce/default.nix b/pkgs/games/marble-marcher-ce/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  buildInputs = [ sfml anttweakbar glm eigen glew ];
> +  nativeBuildInputs = [ cmake makeWrapper copyDesktopItems ];
> +  installFlags = [ "DESTDIR=$(out)" ];
> +
> +  postInstall = ''
> +    mkdir $out/bin
> +    mkdir -p $out/share/icons/
> +    makeWrapper $out/home/MMCE/MarbleMarcher $out/bin/${pname} --chdir $out/home/MMCE

Alright, please add that as a comment.

I'm not 100% sure where the assets should live but `home/` isn't it. I'd be happy with `opt/` but that's a bit too FHS-y for my liking.  
You're far more involved with native game packaging than I am, where do games and assets usually live?
