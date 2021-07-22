From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ventoy-bin: init at 1.0.51
Date: Thu, 22 Jul 2021 01:17:26 +0000
Message-ID: <130824.rc674441740@nixpkgs.nixlore.dev>
In-Reply-To: <130824.rc673415738@nixpkgs.nixlore.dev>
References: <130824@nixpkgs.nixlore.dev> <130824.rc673415738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130824#discussion_r674441740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    for patch in ''${patches[@]}; do
> +        patch -p0 < "$patch"
> +    done
> +    find -type f -name \*.sh -exec chmod a+x {} \;  # Fix permissions.
> +
> +    runHook postPatch
> +  '';
> +  installPhase = ''

Try the stripLen attribute for fetchpatch. Make sure to invalidate the hash to update it.
