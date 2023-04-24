From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: init at 0.7.1.4
Date: Mon, 24 Apr 2023 02:30:12 +0000
Message-ID: <227890.rc1174726479@nixpkgs.nixlore.dev>
In-Reply-To: <227890.patch.5d10e9d24cce@nixpkgs.nixlore.dev>
References: <227890@nixpkgs.nixlore.dev> <227890.patch.5d10e9d24cce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227890#discussion_r1174726479
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/kavita/default.nix b/pkgs/servers/web-apps/kavita/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    npmFlags = [ "--legacy-peer-deps" ];
> +    npmRebuildFlags = [ "--ignore-scripts" ]; # Prevent playwright from trying to install browsers
> +    npmDepsHash = "sha256-w0CuTPyCQyAxULvqd6+GiZaPlO8fh4xLmbEnGA47pL8=";
> +  };
> +
> +  postPatch = ''
> +    sed -i 's:@WEB_ROOT@:$frontend/lib/node_modules/kavita-webui/dist:' API/Controllers/FallbackController.cs API/Startup.cs

```suggestion
    sed -i 's:@WEB_ROOT@:${frontend}/lib/node_modules/kavita-webui/dist:' API/Controllers/FallbackController.cs API/Startup.cs
```
$frontend is not expanded in `FallbackController.cs`
> `return PhysicalFile(Path.Combine("$frontend/lib/node_modules/kavita-webui/dist", "index.html"), "text/HTML");`
