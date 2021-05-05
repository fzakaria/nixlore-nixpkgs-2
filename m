From: "mtetreault" <mtetreault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] segger-jlink: init at 7.20
Date: Wed, 05 May 2021 18:29:19 +0000
Message-ID: <121601.rc626802868@nixpkgs.nixlore.dev>
In-Reply-To: <121601.patch.565445ecb7c0@nixpkgs.nixlore.dev>
References: <121601@nixpkgs.nixlore.dev> <121601.patch.565445ecb7c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121601#discussion_r626802868
X-GitHub-Login: mtetreault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +  buildInputs = [ qt4 libudev ];
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    # Install all files to JLink first
> +    mkdir -p $out/JLink

You could create both folder at the same time.

```
$ mkdir -p $out/{Jlink,bin}
