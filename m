From: "Baitinq" <Baitinq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manga-cli: init at 1.0.5
Date: Sun, 28 Aug 2022 21:42:26 +0000
Message-ID: <188444.rc956785336@nixpkgs.nixlore.dev>
In-Reply-To: <188444.rc956767122@nixpkgs.nixlore.dev>
References: <188444@nixpkgs.nixlore.dev> <188444.rc956767122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188444#discussion_r956785336
X-GitHub-Login: Baitinq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/manga-cli/default.nix b/pkgs/tools/misc/manga-cli/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 manga-cli $out/bin/manga-cli
> +
> +    wrapProgram $out/bin/manga-cli \
> +      --prefix PATH : ${lib.makeBinPath [ bash img2pdf zathura ]}

@SuperSandro2000 Thank you for the suggestion, Ive just implemented it.
