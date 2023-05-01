From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kavita: init
Date: Mon, 01 May 2023 17:52:36 +0000
Message-ID: <228002.rc1181757959@nixpkgs.nixlore.dev>
In-Reply-To: <228002.rc1181562972@nixpkgs.nixlore.dev>
References: <228002@nixpkgs.nixlore.dev> <228002.rc1181562972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228002#discussion_r1181757959
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/kavita/default.nix b/pkgs/servers/web-apps/kavita/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    npmBuildScript = "prod";
> +    npmFlags = [ "--legacy-peer-deps" ];
> +    npmRebuildFlags = [ "--ignore-scripts" ]; # Prevent playwright from trying to install browsers
> +    npmDepsHash = "sha256-w0CuTPyCQyAxULvqd6+GiZaPlO8fh4xLmbEnGA47pL8=";
> +  };
> +
> +  postPatch = ''
> +    sed -i "s:@WEB_ROOT@:$out/lib/kavita-frontend:" API/Controllers/FallbackController.cs API/Startup.cs

There seems to be an issue with this approach.

It apparently can't access `$out` or `$frontend`, so the only way is to use `${frontend}`, but then the frontend attribute won't be overridable (which is something that seems worth keeping). Any ideas?

~Oh apparently I can use the `finalAttrs` approach instead.~ Nevermind, it does not work with `buildDotnetModule`
