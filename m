From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: init at 0.17.0
Date: Tue, 03 Oct 2023 12:45:45 +0000
Message-ID: <258341.rc1344041656@nixpkgs.nixlore.dev>
In-Reply-To: <258341.patch.30d510d152de@nixpkgs.nixlore.dev>
References: <258341@nixpkgs.nixlore.dev> <258341.patch.30d510d152de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258341#discussion_r1344041656
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  postFixup = ''
> +    wrapGApp "$out/opt/Bruno/bruno"
> +    ln -s "$out/opt/Bruno/bruno" "$out/bin/bruno"
> +    substituteInPlace "$out/share/applications/bruno.desktop" \
> +      --replace "/opt/Bruno/bruno" "$out/bin/bruno"
> +  '';
> +

BTW because of the new update please test using `nix-update-script` with passthru.updateScript and test if it updates properly so in the future bots like r-ryantm can do most of the work.

There is more details searching for `passthru.updateScript` in the [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/)
