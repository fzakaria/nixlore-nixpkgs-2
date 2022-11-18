From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinc: init at 0.3.5
Date: Fri, 18 Nov 2022 01:13:44 +0000
Message-ID: <197566.rc1025894902@nixpkgs.nixlore.dev>
In-Reply-To: <197566.patch.a79bf2bfeafb@nixpkgs.nixlore.dev>
References: <197566@nixpkgs.nixlore.dev> <197566.patch.a79bf2bfeafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197566#discussion_r1025894902
X-GitHub-Login: SuperSandro2000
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

```suggestion
    ln -s ${webui}/share/zinc-ui web/dist
```
Does this work?
