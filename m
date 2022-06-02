From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanotts: init at 2021-2-22
Date: Thu, 02 Jun 2022 18:58:37 +0000
Message-ID: <175266.rc888289236@nixpkgs.nixlore.dev>
In-Reply-To: <175266.patch.cfb09121486e@nixpkgs.nixlore.dev>
References: <175266@nixpkgs.nixlore.dev> <175266.patch.cfb09121486e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175266#discussion_r888289236
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/nanotts/default.nix b/pkgs/tools/audio/nanotts/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  patchPhase = ''
> +    substituteInPlace "src/main.cpp" --replace "/usr/share/pico/lang" "$out/share/lang"
> +    echo "" > update_build_version.sh
> +  '';
> +  installPhase = ''
> +    install -Dm755 -t $out/bin nanotts
> +    install -Dm644 -t $out/share/lang $src/lang/*
> +  '';

```suggestion
  '';

```
