From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gf: init at unstable-2022-06-22
Date: Fri, 01 Jul 2022 03:26:14 +0000
Message-ID: <179500.rc911586030@nixpkgs.nixlore.dev>
In-Reply-To: <179500.rc909134985@nixpkgs.nixlore.dev>
References: <179500@nixpkgs.nixlore.dev> <179500.rc909134985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179500#discussion_r911586030
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gf/default.nix b/pkgs/development/tools/misc/gf/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    sha256 = "1b9iggz50l9aksblg1lj64daf2l5kjnkixdw8qjjblp63xz668r7";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper pkg-config ];
> +  buildInputs = [ libX11 gdb ]
> +    ++ lib.optional freetypeSupport freetype;
> +
> +  inherit extensionFolder;

Hum, that's interesting. It requires another approach.

I read the `build.sh` code, however I am not seeing how it detects and builds the extensions. Nothing like a `gcc *.cpp` on it.

Maybe the extension file also modifies the build script?

Until better judgement, remove all the extension stuff.
