From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Sat, 18 Mar 2023 12:07:15 +0000
Message-ID: <221229.rc1141007801@nixpkgs.nixlore.dev>
In-Reply-To: <221229.rc1140387955@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.rc1140387955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1141007801
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,199 +1,265 @@
> [...]
> +  RELEASE = true;
> 
> -  nativeBuildInputs = [ pyqtwebengine.wrapQtAppsHook ];
> -  buildInputs = [ lame mpv-unwrapped libpulseaudio ];
> +  PROTOC_BINARY = "${protobuf}/bin/protoc";
> +  NODE_BINARY = "${nodejs}/bin/node";
> +  YARN_BINARY = "${offlineYarn}/bin/yarn";
> +  PYTHON_BINARY = "${python39}/bin/python";

Neat, I didn't know about that either.

```
$ rg 'lib.getExe' | wc -l
29
$ rg --pcre2 '\$\{([^}]+)\}/bin/\1( |")' | wc -l
1050
```

It doesn't seem very popular though.
I don't mind switching though, sure, done. Thanks for teaching me about that!
