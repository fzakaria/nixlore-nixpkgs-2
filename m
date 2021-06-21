From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wikidpad: init wikidpad-master-2019-07-31
Date: Mon, 21 Jun 2021 22:52:01 +0000
Message-ID: <127724.rc655754171@nixpkgs.nixlore.dev>
In-Reply-To: <127724.patch.f33d2a56923c@nixpkgs.nixlore.dev>
References: <127724@nixpkgs.nixlore.dev> <127724.patch.f33d2a56923c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127724#discussion_r655754171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wikidpad/default.nix b/pkgs/applications/misc/wikidpad/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +#  passthru.updateScript = writeShellScript "wikidpad-updater" ''
> +#    # https://stackoverflow.com/questions/59895/how-can-i-get-the-source-directory-of-a-bash-script-from-within-the-script-itsel
> +#    DIR="$( cd "$( dirname "''${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
> +#    pushd "$DIR"/..
> +#    nix-shell -I nixpkgs=channel:nixos-unstable --pure -p git cacert nix nix-prefetch-github \
> +#      --run "env NIX_PATH=\"$NIX_PATH\" nix-prefetch-github WikidPad WikidPad" > master.json
> +#    '';

Just use the gitUnstableUpdater.
