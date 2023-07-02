From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rotp: init at 1.04
Date: Sun, 02 Jul 2023 15:14:55 +0000
Message-ID: <213867.rc1249568237@nixpkgs.nixlore.dev>
In-Reply-To: <213867.patch.46b3a4935dc3@nixpkgs.nixlore.dev>
References: <213867@nixpkgs.nixlore.dev> <213867.patch.46b3a4935dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213867#discussion_r1249568237
X-GitHub-Login: SuperSandro2000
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

Can we do this the other way around? Cross device copy is slower than first deleting the files.
