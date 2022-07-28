From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Thu, 28 Jul 2022 20:20:48 +0000
Message-ID: <180732.rc932634761@nixpkgs.nixlore.dev>
In-Reply-To: <180732.rc932581990@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.rc932581990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r932634761
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -1,135 +1,229 @@
> [...]
> -    sed -i '/aubio/d' app/external/linux_build_externals.sh
> -    sed -i '/aubio/d' app/linux-prebuild.sh
> +  doCheck = true;
> +
> +  postPatch = ''
> +    # Fix shebangs on files in app
>      patchShebangs app
>    '';

Do you mean move the whole `postPatch` between the `src` and `mixFodDeps` attrs? (just confirming since nixpkgs-hammering does not like that ordering)
