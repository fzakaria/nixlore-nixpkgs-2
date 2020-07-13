From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Mon, 13 Jul 2020 17:27:42 +0000
Message-ID: <92936.rc453811571@nixpkgs.nixlore.dev>
In-Reply-To: <92936.rc453307036@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.rc453307036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r453811571
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubikey-agent/default.nix b/pkgs/tools/security/yubikey-agent/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  patchPhase = lib.optionalString stdenv.isLinux ''
> +    substituteInPlace main.go --replace 'notify-send' ${libnotify}/bin/notify-send
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/yubikey-agent --suffix PATH : $(dirname ${pinentry}/${pinentryBinaryPath})
> +  ''

At least on Linux, `yubikey-agent` could set `PATH` in the `.service` file, so it should already find the right pinentry.

From the screenshots, `yubikey-agent -setup` doesn't look like it uses pinentry to ask for the setup pin, and the README also only suggests starting it via systemd, so I don't really see a need to wrap it with a pinentry (which here would also be `pinentry-curses` btw and probably not what we want).

Even when people use this on non-NixOS, they should have their configured `pinentry` in `$PATH`.
