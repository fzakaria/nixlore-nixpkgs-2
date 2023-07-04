From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rotp: init at 1.04
Date: Tue, 04 Jul 2023 19:21:33 +0000
Message-ID: <213867.rc1252301522@nixpkgs.nixlore.dev>
In-Reply-To: <213867.rc1249568237@nixpkgs.nixlore.dev>
References: <213867@nixpkgs.nixlore.dev> <213867.rc1249568237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213867#discussion_r1252301522
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rotp/default.nix b/pkgs/games/rotp/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # We need the assets, but don't want the source files.
> +    cp -r src/rotp/* "$out/share/rotp/"
> +    find "$out/share/rotp" -type f -name '*java' -exec rm "{}" \;

That's a good point. I've switched the order of steps.
