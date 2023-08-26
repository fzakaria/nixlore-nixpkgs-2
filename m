From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: fix image data mime type detection
Date: Sat, 26 Aug 2023 01:01:02 +0000
Message-ID: <251474.rc1306273144@nixpkgs.nixlore.dev>
In-Reply-To: <251474.rc1306270925@nixpkgs.nixlore.dev>
References: <251474@nixpkgs.nixlore.dev> <251474.rc1306270925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251474#discussion_r1306273144
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-clipboard/default.nix b/pkgs/tools/wayland/wl-clipboard/default.nix
> @@ -22,7 +23,7 @@ stdenv.mkDerivation rec {
>  
>    strictDeps = true;
>    nativeBuildInputs = [ meson ninja pkg-config wayland-scanner ];
> -  buildInputs = [ wayland wayland-protocols ];
> +  buildInputs = [ wayland wayland-protocols xdg-utils ];

I'll look further into this but from what I'm gathering, a simple `postInstall` stage like
```
  postInstall = ''
    wrapProgram $out/bin/wl-copy \
      --prefix PATH : ${xdg-utils}/bin/xdg-mime
  '';
``` 

should achieve this afaik
