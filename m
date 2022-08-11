From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soundux: init at 0.2.7
Date: Thu, 11 Aug 2022 20:52:48 +0000
Message-ID: <185858.rc943930740@nixpkgs.nixlore.dev>
In-Reply-To: <185858.rc943818660@nixpkgs.nixlore.dev>
References: <185858@nixpkgs.nixlore.dev> <185858.rc943818660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185858#discussion_r943930740
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    patchelf \
> +      --add-needed libwnck-3.so \
> +      --add-needed libpipewire-0.3.so \
> +      --add-needed libpulse.so \
> +      "$out/bin/soundux"

GitHub's UI is not making it clear which lines you are commenting on here, so I'll assume you are commenting on both the `postInstall` and `postFixup` phases.

Regarding the `postInstall`, upstream's build system is poorly written, and insists on installing to both `/opt` and `/usr/share` (although the latter gets transformed to `/var/empty/share` during the configure phase somehow, and I have been unable to figure out why).

Regarding the `postFixup`, the `soundux` binary loads some of its dependencies with `dlsym`, so `autoPatchelf` will not add them to the `RPATH` without this here.
