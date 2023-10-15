From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maa-assistant-arknights: init at 5.2.0, maa-cli: init at 0.4.4
Date: Sun, 15 Oct 2023 22:51:20 +0000
Message-ID: <254916.rc1359965485@nixpkgs.nixlore.dev>
In-Reply-To: <254916.rc1359946481@nixpkgs.nixlore.dev>
References: <254916@nixpkgs.nixlore.dev> <254916.rc1359946481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254916#discussion_r1359965485
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maa-x/package.nix b/pkgs/by-name/ma/maa-x/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    makeWrapper ${electron}/bin/electron $out/bin/MaaX \
> +      --argv0 "MaaX" \
> +      --add-flags "$out/share/${pname}/dist/main/index.cjs" \
> +      --set LD_LIBRARY_PATH "$LD_LIBRARY_PATH:${stdenv.cc.cc.lib}/lib/"
> +
> +    sed -i '1a mkdir -p ~/.config/Electron\
> +    rm -rfv ~/.config/Electron/platform-tools\
> +    ln -s ${android-tools}/bin ~/.config/Electron/platform-tools' $out/bin/MaaX

> No, please don't.

Has asked upstream fixed it.
