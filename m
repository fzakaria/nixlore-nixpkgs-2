From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-language-server: init at 0.48.1
Date: Fri, 06 Nov 2020 16:03:53 +0000
Message-ID: <102664.rc518847803@nixpkgs.nixlore.dev>
In-Reply-To: <102664.patch.49280e8bb8b8@nixpkgs.nixlore.dev>
References: <102664@nixpkgs.nixlore.dev> <102664.patch.49280e8bb8b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102664#discussion_r518847803
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vala-language-server/default.nix b/pkgs/development/tools/vala-language-server/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    scdoc
> +    # GNOME Builder Plugin
> +    dash

the nix sandbox has /bin/sh, so I wonder if find_program https://github.com/benwaffle/vala-language-server/blob/master/plugins/gnome-builder/meson.build#L7 considers /bin, or maybe we'd have to do
```
preBuild = ''
  # sh for gnome-builder-plugin
  export PATH=$PATH:/bin
'';
