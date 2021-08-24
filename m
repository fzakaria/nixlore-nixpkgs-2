From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rehex: 0.3.1 -> 0.3.91
Date: Tue, 24 Aug 2021 13:13:19 +0000
Message-ID: <135437.rc694836917@nixpkgs.nixlore.dev>
In-Reply-To: <135437.patch.cd39a842fd58@nixpkgs.nixlore.dev>
References: <135437@nixpkgs.nixlore.dev> <135437.patch.cd39a842fd58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135437#discussion_r694836917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rehex/default.nix b/pkgs/applications/editors/rehex/default.nix
> @@ -1,36 +1,42 @@
> [...]
> +  postPatch = ''
>      substituteInPlace Makefile.osx --replace 'iconutil -c icns -o $@ $(ICONSET)' \
>        'png2icns $@ $(ICONSET)/icon_16x16.png $(ICONSET)/icon_32x32.png $(ICONSET)/icon_128x128.png $(ICONSET)/icon_256x256.png $(ICONSET)/icon_512x512.png'
>    '';
>  
> -  nativeBuildInputs = lib.optionals (stdenv.isDarwin) [ libicns ];
> +  nativeBuildInputs = [ pkg-config ]
> +    ++ lib.optionals (stdenv.isDarwin) [ libicns ];

```suggestion
    ++ lib.optionals stdenv.isDarwin [ libicns ];
```
