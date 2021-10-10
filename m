From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dialogbox: init at 1.0+unstable=2020-11-16
Date: Sun, 10 Oct 2021 17:15:06 +0000
Message-ID: <141153.rc725669839@nixpkgs.nixlore.dev>
In-Reply-To: <141153.rc725664727@nixpkgs.nixlore.dev>
References: <141153@nixpkgs.nixlore.dev> <141153.rc725664727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141153#discussion_r725669839
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dialogbox/default.nix b/pkgs/tools/misc/dialogbox/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -d $out/{bin,share/doc/${pname}}
> +    install dist/dialogbox $out/bin
> +    cp -r demos $out/share/doc/${pname}/demos

`/usr/share/doc/${pname}` is a commonplace for general documentation.
The only exception I can think is Slackware, that uses `/usr/doc/${pname}`.

I don't think it will be harmful here.
