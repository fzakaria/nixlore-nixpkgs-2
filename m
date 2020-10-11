From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Sun, 11 Oct 2020 20:42:16 +0000
Message-ID: <98917.rc502963410@nixpkgs.nixlore.dev>
In-Reply-To: <98917.patch.85c15c4ccbd9@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.patch.85c15c4ccbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r502963410
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    patchShebangs $out/lib/klipper/console.py
> +    patchShebangs $out/lib/klipper/klippy.py
> +    patchShebangs $out/lib/klipper/parsedump.py
> +  '';

This should be done automatically by `patchShebangsAuto`.
