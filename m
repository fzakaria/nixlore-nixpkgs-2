From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinc: init at 0.3.5
Date: Fri, 18 Nov 2022 17:39:56 +0000
Message-ID: <197566.rc1026711454@nixpkgs.nixlore.dev>
In-Reply-To: <197566.rc1025894902@nixpkgs.nixlore.dev>
References: <197566@nixpkgs.nixlore.dev> <197566.rc1025894902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197566#discussion_r1026711454
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/zinc/default.nix b/pkgs/servers/search/zinc/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +in
> +buildGoModule rec {
> +  pname = "zinc";
> +  inherit src version;
> +
> +  preBuild = ''
> +    cp -r ${webui}/share/zinc-ui web/dist

Nope. Fails with 

`embed.go:23:12: pattern web/dist: cannot embed irregular file web/dist`
