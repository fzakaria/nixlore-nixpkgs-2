From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roam-research: init at 0.0.18
Date: Fri, 27 Jan 2023 10:25:50 +0000
Message-ID: <212480.rc1088801029@nixpkgs.nixlore.dev>
In-Reply-To: <212480.patch.49d6651dc800@nixpkgs.nixlore.dev>
References: <212480@nixpkgs.nixlore.dev> <212480.patch.49d6651dc800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212480#discussion_r1088801029
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/roam-research/default.nix b/pkgs/applications/office/roam-research/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    mv opt "$out/"
> +
> +    ln -s "$out/opt/Roam Research/roam-research" "$out/bin/roam-research"
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath "${libPath}:$out/opt/Roam Research:\$ORIGIN" "$out/opt/Roam Research/roam-research"

You may use `autoPatchelfHook`
