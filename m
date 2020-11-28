From: "vanbeast" <vanbeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddie-ui: init at 2.20.0
Date: Sat, 28 Nov 2020 06:43:23 +0000
Message-ID: <105195.rc531950137@nixpkgs.nixlore.dev>
In-Reply-To: <105195.rc531826072@nixpkgs.nixlore.dev>
References: <105195@nixpkgs.nixlore.dev> <105195.rc531826072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105195#discussion_r531950137
X-GitHub-Login: vanbeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/eddie-ui/default.nix b/pkgs/applications/networking/eddie-ui/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mkdir -p $out/lib/eddie-ui
> +    cp repository/linux_arch/bundle/eddie-ui/usr/bin/eddie-ui $out/bin/eddie-ui
> +    substituteInPlace $out/bin/eddie-ui --replace '/usr/' $out/
> +    chmod +x $out/bin/eddie-ui

Regarding this part. I wanted to ask maybe there is a better way instead of copying Arch script. The script is:
`mono /usr/lib/eddie-ui/eddie-ui.exe --path.resources=/usr/share/eddie-ui --path.exec="$0" "$@"`.
Can we use some Nix wrapper function here?
