From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: init at 1.0.80
Date: Sun, 03 Sep 2023 17:15:16 +0000
Message-ID: <253113.rc1314290761@nixpkgs.nixlore.dev>
In-Reply-To: <253113.patch.ee6a7153f8e5@nixpkgs.nixlore.dev>
References: <253113@nixpkgs.nixlore.dev> <253113.patch.ee6a7153f8e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253113#discussion_r1314290761
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ticktick/default.nix b/pkgs/applications/office/ticktick/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  unpackPhase = ''
> +    mkdir -p "$out/share" "$out/opt/${final.pname}" "$out/bin"
> +    dpkg-deb --fsys-tarfile "$src" | tar --extract --directory="$out"
> +  '';
> +
> +  installPhase = ''
> +    cp -av $out/opt/TickTick/* $out/opt/${final.pname}

Please add `runHook preInstall` here and `runHook postInstall` at the end.
