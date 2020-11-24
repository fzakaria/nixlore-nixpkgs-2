From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-mutable: init
Date: Tue, 24 Nov 2020 00:53:03 +0000
Message-ID: <103668.rc529092137@nixpkgs.nixlore.dev>
In-Reply-To: <103668.patch.b44c51a81369@nixpkgs.nixlore.dev>
References: <103668@nixpkgs.nixlore.dev> <103668.patch.b44c51a81369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103668#discussion_r529092137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/mutable.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/mutable.nix
> @@ -0,0 +1,127 @@
> [...]
> +      exit 1
> +    fi
> +
> +    TBB_HOME=''${XDG_DATA_HOME:-"$HOME/.local/share"}/tor-browser-mutable
> +
> +    # Copy the runtime if not present
> +    if ! [[ -f "$TBB_HOME/start-tor-browser" ]]
> +    then

```suggestion
    if [[ ! -f "$TBB_HOME/start-tor-browser" ]]; then
```
