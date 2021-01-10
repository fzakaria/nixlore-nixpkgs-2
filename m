From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlclient: init at 4.12.0
Date: Sun, 10 Jan 2021 16:28:08 +0000
Message-ID: <106052.rc554590452@nixpkgs.nixlore.dev>
In-Reply-To: <106052.patch.ca9c13d1bf9d@nixpkgs.nixlore.dev>
References: <106052@nixpkgs.nixlore.dev> <106052.patch.ca9c13d1bf9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106052#discussion_r554590452
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/tlclient/default.nix b/pkgs/applications/networking/remote/tlclient/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +     cp -R lib "$out/"
> +
> +    install -Dm644 "etc/tlclient.conf" "$out/etc/tlclient.conf"
> +    install -Dm755 "bin/tlclient" "$out/bin/tlclient"
> +    install -Dm755 "bin/tlclient-openconf" "$out/bin/tlclient-openconf"
> +
> +    install -Dm644 "${tlclient-png}" "$out/share/tlclient/tlclient.png"
> +  '';

It is missing the desktop item, I think because you forgot to add the `runHook preInstall` at the start of `installPhase` and `runHook postInstall` at the end of it.
