From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.66.2 -> 1.67.1
Date: Wed, 11 May 2022 13:20:10 +0000
Message-ID: <172549.rc870293590@nixpkgs.nixlore.dev>
In-Reply-To: <172549.rc870290374@nixpkgs.nixlore.dev>
References: <172549@nixpkgs.nixlore.dev> <172549.rc870290374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172549#discussion_r870293590
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update-vscodium.sh b/pkgs/applications/editors/vscode/update-vscodium.sh
> @@ -27,7 +27,11 @@ update_vscodium () {
> [...]
>  
>  VSCODIUM_VER=$(curl -Ls -w %{url_effective} -o /dev/null https://github.com/VSCodium/vscodium/releases/latest | awk -F'/' '{print $NF}')
> -sed -i "s/version = \".*\"/version = \"${VSCODIUM_VER}\"/" "$ROOT/vscodium.nix"
> +
> +# TODO: update this as soon as the armv7l-linux build is fixed
> +# https://github.com/VSCodium/vscodium/issues/1072
> +# sed -i "s/version = \".*\"/version = \"${VSCODIUM_VER}\"/" "$ROOT/vscodium.nix"
> +sed -i "s/version = if stdenv.isAarch32 then \"1.66.2\" else \".*\"/version = if stdenv.isAarch32 then \"1.66.2\" else \"${VSCODIUM_VER}\"/" "$ROOT/vscodium.nix"

(I'm assuming next versions will just have aarch32 support)
