From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redux: init at 1.2.2
Date: Mon, 24 Jan 2022 20:34:39 +0000
Message-ID: <156595.rc791129994@nixpkgs.nixlore.dev>
In-Reply-To: <156595.r861484864@nixpkgs.nixlore.dev>
References: <156595@nixpkgs.nixlore.dev> <156595.r861484864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156595#discussion_r791129994
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/redux/default.nix b/pkgs/applications/audio/redux/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +    ln -s ${libX11}/lib/*.so* $out/lib/
> +    ln -s ${alsa-lib}/lib/*.so* $out/lib/
> +    ln -s ${stdenv.cc.cc.lib}/lib/libstdc++.so.6 $out/lib/
> +  '';
> +
> +  postFixup = ''
> +    patchelf \

Can we use `autoPatchelfHook`?
