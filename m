From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamos-devkit: init at 0.20221101
Date: Sun, 27 Nov 2022 21:06:55 +0000
Message-ID: <201671.rc1033009692@nixpkgs.nixlore.dev>
In-Reply-To: <201671.rc1027022810@nixpkgs.nixlore.dev>
References: <201671@nixpkgs.nixlore.dev> <201671.rc1027022810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201671#discussion_r1033009692
X-GitHub-Login: Myaats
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

I guess patching shebang is the wrong term, it will be more accurate to say that it won't wrap it, which means the python packages are not available within the `steamos-devkit` shebang script in bin
