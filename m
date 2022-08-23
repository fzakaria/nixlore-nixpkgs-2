From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soundux: init at 0.2.7
Date: Tue, 23 Aug 2022 09:34:10 +0000
Message-ID: <185858.rc952383532@nixpkgs.nixlore.dev>
In-Reply-To: <185858.patch.28b3bd0395a5@nixpkgs.nixlore.dev>
References: <185858@nixpkgs.nixlore.dev> <185858.patch.28b3bd0395a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185858#discussion_r952383532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    # Wnck, PipeWire, and PulseAudio are dlopen-ed by Soundux, so they do
> +    # not end up on the RPATH during the build process.
> +    for f in "${libwnck}/lib" "${pipewire.lib}/lib" "${libpulseaudio}/lib"; do
> +      patchelf --add-rpath "$f" "$out/opt/soundux-${version}"
> +    done

Can we do this in one patchelf invocation? lib.makeLibPath could be handy here.
