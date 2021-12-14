From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] url-bot-rs: init at 0.3.1; nixos/url-bot-rs: init
Date: Tue, 14 Dec 2021 19:11:57 +0000
Message-ID: <105315.rc768967509@nixpkgs.nixlore.dev>
In-Reply-To: <105315.rc768041319@nixpkgs.nixlore.dev>
References: <105315@nixpkgs.nixlore.dev> <105315.rc768041319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105315#discussion_r768967509
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/url-bot-rs/default.nix b/pkgs/applications/networking/irc/url-bot-rs/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    #!nix-shell -i bash -p common-updater-scripts curl jq
> +
> +    set -euo pipefail
> +
> +    version=$(curl https://api.github.com/repos/${owner}/${repo}/releases/latest | jq --exit-status -r ".tag_name")
> +    curl -o ${toString ./Cargo.lock} https://raw.githubusercontent.com/${owner}/${repo}/$version/Cargo.lock
> +    update-source-version ${pname} "''${version#v}"
> +  '';

Right back at you!

https://github.com/nuxeh/url-bot-rs/releases/tag/v0.3.2
