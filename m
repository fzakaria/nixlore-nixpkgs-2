From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher-ce: init at 1.4.5
Date: Sun, 30 Apr 2023 17:33:12 +0000
Message-ID: <229146.rc1181267130@nixpkgs.nixlore.dev>
In-Reply-To: <229146.rc1181264613@nixpkgs.nixlore.dev>
References: <229146@nixpkgs.nixlore.dev> <229146.rc1181264613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229146#discussion_r1181267130
X-GitHub-Login: Rampoina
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

I see two options. Move the assets to `share` in `postInstall` or patch the `CMakeLists.txt` file to change `home` to `share`
Which one would you prefer @Atemu ?
