From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: add libintl dependency on darwin
Date: Mon, 09 May 2022 23:52:40 +0000
Message-ID: <172230.rc868607453@nixpkgs.nixlore.dev>
In-Reply-To: <172230.patch.d915c82b21f6@nixpkgs.nixlore.dev>
References: <172230@nixpkgs.nixlore.dev> <172230.patch.d915c82b21f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172230#discussion_r868607453
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -105,8 +103,10 @@ stdenv.mkDerivation rec {
> [...]
>      "-Dudevrulesdir=${placeholder "out"}/lib/udev/rules.d"
>    ]
> -    ++ lib.optional (stdenv.isLinux && useSystemd) "-Dsystemduserunitdir=${placeholder "out"}/lib/systemd/user"
> -    ;
> +  ++ lib.optional (stdenv.isLinux && useSystemd) "-Dsystemduserunitdir=${placeholder "out"}/lib/systemd/user"
> +  ++ lib.optionals (stdenv.isDarwin) [
> +    "-Doss-output=disabled"
> +  ];

```suggestion
  ++ lib.optional (stdenv.isDarwin) "-Doss-output=disabled";
```
