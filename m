From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Mon, 13 Jul 2020 17:29:11 +0000
Message-ID: <92936.rc453812503@nixpkgs.nixlore.dev>
In-Reply-To: <92936.rc453307307@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.rc453307307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r453812503
X-GitHub-Login: flokli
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

its cleaner, and the somewhat recommended way to patch these things. If the `.service` suddenly switches from `/usr/local/bin` to `/bin`, we just end up not substituting anymore, and the unit silently breaks.

The patch will fail loudly.
