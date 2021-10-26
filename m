From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ckb-next: fix audio by adding libpulseaudio
Date: Tue, 26 Oct 2021 20:51:19 +0000
Message-ID: <143023.rc736909244@nixpkgs.nixlore.dev>
In-Reply-To: <143023.patch.ea305ea01f87@nixpkgs.nixlore.dev>
References: <143023@nixpkgs.nixlore.dev> <143023.patch.ea305ea01f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143023#discussion_r736909244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
> @@ -20,7 +21,7 @@ mkDerivation rec {
>      qttools
>      qtx11extras
>      libdbusmenu
> -  ];
> +  ] ++ lib.optionals enableLibpulseaudio [ libpulseaudio ];

```suggestion
  ] ++ lib.optional enableLibpulseaudio ibpulseaudio;
```
