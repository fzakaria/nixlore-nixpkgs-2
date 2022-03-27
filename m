From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmusfm: use versiont tags, add compile options
Date: Sun, 27 Mar 2022 14:43:15 +0000
Message-ID: <142135.rc835917827@nixpkgs.nixlore.dev>
In-Reply-To: <142135.patch.8cfa20f76eab@nixpkgs.nixlore.dev>
References: <142135@nixpkgs.nixlore.dev> <142135.patch.8cfa20f76eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142135#discussion_r835917827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cmusfm/default.nix b/pkgs/applications/audio/cmusfm/default.nix
> @@ -1,18 +1,22 @@
> [...]
> +    sha256 = "1px2is80jdxchg8cpn5cizg6jvcbzyxl0qzs3bn0k3d10qjvdww5";
>    };
> -  # building
> -  configureFlags = [ "--enable-libnotify" ];
> +
> +  configureFlags = lib.optional libnotifySupport "--enable-libnotify"
> +    ++ lib.optional debug "--enable-debug";
>    nativeBuildInputs = [ autoreconfHook pkg-config ];

```suggestion
    ++ lib.optional debug "--enable-debug";

  nativeBuildInputs = [ autoreconfHook pkg-config ];

```
