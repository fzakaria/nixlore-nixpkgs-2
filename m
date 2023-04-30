From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher-ce: init at 1.4.5
Date: Sun, 30 Apr 2023 20:13:52 +0000
Message-ID: <229146.rc1181287991@nixpkgs.nixlore.dev>
In-Reply-To: <229146.patch.f5332168e9a7@nixpkgs.nixlore.dev>
References: <229146@nixpkgs.nixlore.dev> <229146.patch.f5332168e9a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229146#discussion_r1181287991
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/marble-marcher-ce/default.nix b/pkgs/games/marble-marcher-ce/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  buildInputs = [ sfml anttweakbar glm eigen glew ];
> +  nativeBuildInputs = [ cmake makeWrapper copyDesktopItems ];
> +  installFlags = [ "DESTDIR=$(out)" ];
> +
> +  prePatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace '/home/MMCE' '/share/MMCE'
> +  '';

Again, always comment weird stuff like this. Ideally link the issue too.
