From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Sun, 12 Jul 2020 14:05:16 +0000
Message-ID: <92936.rc453320774@nixpkgs.nixlore.dev>
In-Reply-To: <92936.rc453307036@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.rc453307036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r453320774
X-GitHub-Login: philandstuff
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

Yes it is, for users who don't run yubikey-agent via systemd.  In particular, the systemd unit is no use on macOS, but yubikey-agent needs a way to find pinentry-mac.

EDIT: to expand a bit further, I don't like the idea of building a yubikey-agent binary which doesn't work on its own, but instead absolutely requires a pinentry implementation on PATH somewhere.  Even if pinentry is something we expect to be configured somehow, and PATH is the only affordance for configuring it, it doesn't sit right to have a non-functional binary as the output to this package.
