From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soundux: init at 0.2.7
Date: Mon, 15 Aug 2022 23:34:51 +0000
Message-ID: <185858.rc946221285@nixpkgs.nixlore.dev>
In-Reply-To: <185858.rc943818660@nixpkgs.nixlore.dev>
References: <185858@nixpkgs.nixlore.dev> <185858.rc943818660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185858#discussion_r946221285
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

I have changed this to add the `/lib` paths for these packages to the `RPATH` of the (actual) soundux executable, since they are `dlopen`-ed by Soundux.
