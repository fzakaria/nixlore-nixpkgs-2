From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kavita: init
Date: Mon, 01 May 2023 13:12:23 +0000
Message-ID: <228002.rc1181562972@nixpkgs.nixlore.dev>
In-Reply-To: <228002.patch.71eb54d28659@nixpkgs.nixlore.dev>
References: <228002@nixpkgs.nixlore.dev> <228002.patch.71eb54d28659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228002#discussion_r1181562972
X-GitHub-Login: AndersonTorres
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

There is a specific function for those @@-substitutions, namely `substituteAll`. 
Look at the example:

https://github.com/NixOS/nixpkgs/blob/6027cc8c1c4567d8e6d02c5ac1e4b8ff1193c08d/pkgs/tools/system/wsysmon/default.nix#L26-L29
