From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Sun, 12 Jul 2020 11:55:38 +0000
Message-ID: <92936.rc453307036@nixpkgs.nixlore.dev>
In-Reply-To: <92936.patch.e4029c34fcf2@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.patch.e4029c34fcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r453307036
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

Is this needed, given we do this in https://github.com/NixOS/nixpkgs/pull/92936/files#diff-6da48b1dc2094af876032e2524e12ef5R76?
