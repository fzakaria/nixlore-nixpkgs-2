From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remnote: refactor
Date: Sat, 26 Aug 2023 14:14:08 +0000
Message-ID: <251546.rc1306443401@nixpkgs.nixlore.dev>
In-Reply-To: <251546.patch.d09003c93aa5@nixpkgs.nixlore.dev>
References: <251546@nixpkgs.nixlore.dev> <251546.patch.d09003c93aa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251546#discussion_r1306443401
X-GitHub-Login: matthiasbeyer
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

I believe that `desktopItem` is a valid attribute for `mkDerivation`, which would make that unnecessary. Could you check?
