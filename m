From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdlpop: init at 1.21
Date: Tue, 13 Apr 2021 00:47:12 +0000
Message-ID: <109146.rc612047831@nixpkgs.nixlore.dev>
In-Reply-To: <109146.rc612024647@nixpkgs.nixlore.dev>
References: <109146@nixpkgs.nixlore.dev> <109146.rc612024647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109146#discussion_r612047831
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sdlpop/default.nix b/pkgs/games/sdlpop/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 prince $out/bin/.prince-bin
> +    substituteAll ${./prince.sh} $out/bin/prince
> +    chmod +x $out/bin/prince
> +
> +    cp -r data doc mods SDLPoP.ini $out/

Good catch! Thank you, fixed in force-push.
