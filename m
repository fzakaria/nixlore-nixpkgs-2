From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-mutable: init
Date: Thu, 26 Nov 2020 07:30:50 +0000
Message-ID: <103668.rc530820307@nixpkgs.nixlore.dev>
In-Reply-To: <103668.rc529091962@nixpkgs.nixlore.dev>
References: <103668@nixpkgs.nixlore.dev> <103668.rc529091962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103668#discussion_r530820307
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/mutable.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/mutable.nix
> @@ -0,0 +1,127 @@
> [...]
> +  inherit (tor-browser-bundle-bin.meta.passthru) src srcs version;
> +
> +  # Bootstrapping script
> +  tor-browser-bootstrap = writers.writeBash "tor-browser-bootstrap" ''
> +    set -o errexit -o pipefail
> +
> +    if ! [[ -v XDG_DATA_HOME || -v HOME ]]
> +    then

makes sense to follow shellcheck I guess
