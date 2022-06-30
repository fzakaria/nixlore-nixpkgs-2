From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gf: init at unstable-2022-06-22
Date: Thu, 30 Jun 2022 00:03:51 +0000
Message-ID: <179500.rc910500161@nixpkgs.nixlore.dev>
In-Reply-To: <179500.rc909134985@nixpkgs.nixlore.dev>
References: <179500@nixpkgs.nixlore.dev> <179500.rc909134985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179500#discussion_r910500161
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

Well, I took some time reading the README.
I need to know a thing or two.

First, those third party extensions are loaded when the program is running, or they need to be present on build time?

Because, if they are to be loaded at runtime, then you do not need to include them at all - you just tell the running program to read them somehow.
This is not a case similar to ST, because ST patches explicitly modify the source code.

Else, the things are a bit more complicated. 

I suppose those extensions are handled by a proprietary license, and they can't be easily downloaded. There are some support for such proprietary things on Nixpkgs, however this is not recommended.
