From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: init at 1.27.2.13801
Date: Thu, 15 Dec 2022 20:36:31 +0000
Message-ID: <206288.rc1050112206@nixpkgs.nixlore.dev>
In-Reply-To: <206288.patch.afad573a6d25@nixpkgs.nixlore.dev>
References: <206288@nixpkgs.nixlore.dev> <206288.patch.afad573a6d25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206288#discussion_r1050112206
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jetbrains-toolbox/default.nix b/pkgs/applications/misc/jetbrains-toolbox/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    cp -r ${desktopItem}/share/applications/*  $out/share/applications/
> +    makeWrapper ${appimage}/bin/${name} $out/bin/${name} --append-flags "--update-failed"
> +  '';
> +  meta = with lib; {
> +    description = "Jetbrains Toolbox";
> +    homepage = "https://jetbrains.com/";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ aipopov ];

Ofborg eval failed because `aipopov` isn't in the maintainers list. Did you mean `AnatolyPopov`? https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L803
