From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: init at 2.2.3
Date: Sun, 31 Jan 2021 23:48:18 +0000
Message-ID: <111366.rc567504613@nixpkgs.nixlore.dev>
In-Reply-To: <111366.rc567454014@nixpkgs.nixlore.dev>
References: <111366@nixpkgs.nixlore.dev> <111366.rc567454014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111366#discussion_r567504613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/fishnet/assets.nix b/pkgs/servers/fishnet/assets.nix
> @@ -0,0 +1,61 @@
> [...]
> +    rm *.exe.xz
> +    find \! -name "*.xz" -delete
> +    # Extract .xz files, except *.nnue.xz
> +    # We don't have to unpack the latter and it takes ages to repack
> +    find -name "*.xz" \! -name "*.nnue.xz" | xargs unxz -v
> +
> +    runHook postPatch
> +  '';

Patches in patches are then no longer applied.
