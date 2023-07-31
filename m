From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argotlunar: init at 2.1.0
Date: Mon, 31 Jul 2023 00:14:51 +0000
Message-ID: <246251.rc1278643538@nixpkgs.nixlore.dev>
In-Reply-To: <246251.patch.357bb3159cf4@nixpkgs.nixlore.dev>
References: <246251@nixpkgs.nixlore.dev> <246251.patch.357bb3159cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246251#discussion_r1278643538
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/argotlunar/default.nix b/pkgs/applications/audio/argotlunar/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    cmake . -B cmake-build
> +  '';
> +
> +  buildPhase = ''
> +    cmake --build cmake-build --target all
> +  '';
> +
> +  installPhase = ''

Does `make install`  not already do the right thing for this software? If it does, you could get rid of this entirely.

If not, you should figure out how to get rid of that `/build/` path because I don't think this is something you can rely on to stay constant. For example I think this might not be a valid path when building without Nix sandboxing enabled.
