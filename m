From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: init at 0.7.1.4
Date: Fri, 28 Apr 2023 19:43:17 +0000
Message-ID: <227890.rc1180757557@nixpkgs.nixlore.dev>
In-Reply-To: <227890.rc1180520893@nixpkgs.nixlore.dev>
References: <227890@nixpkgs.nixlore.dev> <227890.rc1180520893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227890#discussion_r1180757557
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/kavita/default.nix b/pkgs/servers/web-apps/kavita/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    sed -i "s:@WEB_ROOT@:$out/lib/kavita-frontend:" API/Controllers/FallbackController.cs API/Startup.cs
> +  '';
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +  autoPatchelfIgnoreMissingDeps = [ "*" ];

Not sure why I added it in the first place, but you're right, it seems to work nicely! [Fixed](https://github.com/NixOS/nixpkgs/compare/963cf84ee5fbdbff67ce860851b258d318c60e30..5d10e9d24cceb532d716cc78a530671750d396bb).
