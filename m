From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Sat, 10 Apr 2021 06:20:36 +0000
Message-ID: <118921.rc611004286@nixpkgs.nixlore.dev>
In-Reply-To: <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r611004286
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +    libopus
> +    opusfile
> +    libogg
> +    libvorbis
> +    libjpeg
> +    libwebp
> +    libpng
> +    libtheora # TODO: drop this one when 0.52 is released

How about something like 
```
...
libpng
] ++ (assert (assertMsg (lib.versionOlder version "0.52") "This dependency should be removed starting from version 0.52."); [ libtheora]);
````
