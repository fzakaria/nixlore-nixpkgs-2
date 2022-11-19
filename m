From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamos-devkit: init at 0.20221101
Date: Sat, 19 Nov 2022 02:59:08 +0000
Message-ID: <201671.rc1027022810@nixpkgs.nixlore.dev>
In-Reply-To: <201671.patch.c4e46d958cff@nixpkgs.nixlore.dev>
References: <201671@nixpkgs.nixlore.dev> <201671.patch.c4e46d958cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201671#discussion_r1027022810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/steamos-devkit/default.nix b/pkgs/development/tools/steamos-devkit/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +      # Workaround to get pysdl to work on wayland, remove when https://gitlab.steamos.cloud/devkit/steamos-devkit/-/issues/1 is solved.
> +      if os.environ.get("XDG_SESSION_TYPE") == "wayland":
> +        os.environ["SDL_VIDEODRIVER"] = "wayland"
> +
> +      import devkit_client.gui2
> +      devkit_client.gui2.main()
> +    ''} $out/bin/steamos-devkit

This should be done in a let in and symlinked here
