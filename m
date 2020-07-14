From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Tue, 14 Jul 2020 20:45:38 +0000
Message-ID: <92936.rc454633991@nixpkgs.nixlore.dev>
In-Reply-To: <92936.rc453307307@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.rc453307307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r454633991
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubikey-agent/default.nix b/pkgs/tools/security/yubikey-agent/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/yubikey-agent --suffix PATH : $(dirname ${pinentry}/${pinentryBinaryPath})
> +  ''
> +  + lib.optionalString stdenv.isLinux ''
> +    mkdir -p $out/lib/systemd/user
> +    substitute ${./yubikey-agent.service} $out/lib/systemd/user/yubikey-agent.service \
> +      --replace '/usr/local/bin' "$out/bin"

I suspect that moving to `substituteAll` and moving to an upstream systemd service like in https://github.com/FiloSottile/yubikey-agent/pull/43 are mutually exclusive.  I'm more keen on using an upstream systemd service, so I'll see how that PR plays out.
