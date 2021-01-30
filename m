From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nikto: init at 2.2.0
Date: Sat, 30 Jan 2021 16:12:19 +0000
Message-ID: <111299.rc567265791@nixpkgs.nixlore.dev>
In-Reply-To: <111299.patch.cfd0e90f31bd@nixpkgs.nixlore.dev>
References: <111299@nixpkgs.nixlore.dev> <111299.patch.cfd0e90f31bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111299#discussion_r567265791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nikto/default.nix b/pkgs/tools/networking/nikto/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir $out
> +    install -d "$out/share"
> +    cp -a program/* "$out/share"
> +    install -Dm 755 "program/nikto.pl" "$out/bin/nikto"
> +    install -Dm 644 program/nikto.conf.default "$out/etc/nikto.conf"
> +    install -Dm 644 documentation/nikto.1 "$out/share/man/man1/nikto.1"

Please use installManPage.
