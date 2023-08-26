From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remnote: refactor
Date: Sat, 26 Aug 2023 16:53:43 +0000
Message-ID: <251546.rc1306487990@nixpkgs.nixlore.dev>
In-Reply-To: <251546.rc1306443401@nixpkgs.nixlore.dev>
References: <251546@nixpkgs.nixlore.dev> <251546.rc1306443401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251546#discussion_r1306487990
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
> @@ -1,14 +1,45 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    install ${appexec}/bin/remnote-${version} $out/bin/remnote
> +    mkdir -p $out/share/applications
> +    install -D "${desktopItem}/share/applications/"* -t $out/share/applications/

> I believe that `desktopItem` is a valid attribute for `mkDerivation`, which would make that unnecessary. Could you check?

Hmm. I couldn't find any documentation to that effect, and my googling was fruitless. I tried adding it within `mkDerivation`, but couldn't get a desktop file to output. My original method basically copies what is done in the obsidian build file:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/obsidian/default.nix
