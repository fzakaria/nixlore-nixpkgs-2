From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infra-arcana: init at 21.0.1
Date: Mon, 20 Jun 2022 13:44:30 +0000
Message-ID: <178069.rc901678398@nixpkgs.nixlore.dev>
In-Reply-To: <178069.patch.c6f43663056a@nixpkgs.nixlore.dev>
References: <178069@nixpkgs.nixlore.dev> <178069.patch.c6f43663056a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178069#discussion_r901678398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/infra-arcana/default.nix b/pkgs/games/infra-arcana/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    # Uses relative paths when looking for assets
> +    wrapProgram $out/opt/ia/ia --run "cd $out/opt/ia"
> +    ln -s $out/opt/ia/ia $out/bin/infra-arcana
> +
> +    runHook postInstall
> +  '';
> +
> +  dontFixup = true;

Why do we want to disable fixup phase?
