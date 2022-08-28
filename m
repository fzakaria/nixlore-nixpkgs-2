From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtklock: init at 2.0.1
Date: Sun, 28 Aug 2022 12:40:44 +0000
Message-ID: <186055.rc956722598@nixpkgs.nixlore.dev>
In-Reply-To: <186055.patch.edc3ece6df8f@nixpkgs.nixlore.dev>
References: <186055@nixpkgs.nixlore.dev> <186055.patch.edc3ece6df8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186055#discussion_r956722598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/gtklock/default.nix b/pkgs/tools/wayland/gtklock/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +  nativeBuildInputs = [
> +    wayland
> +    gtk3
> +    pkg-config
> +    pam
> +    gtk-layer-shell
> +  ];

```suggestion
  strictDeps = true;

  nativeBuildInputs = [
    scdoc
    pkg-config
  ];

  buildInputs = [
    wayland
    gtk3
    pam
    gtk-layer-shell
  ];
```

strictDeps enforces the extra strictness for cross compiling also when not cross compiling. If the package does not build with it then the dependencies are not quite correct.
