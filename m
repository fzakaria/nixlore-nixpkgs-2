From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 10.0.18 -> 10.5.2
Date: Sat, 17 Jul 2021 21:48:13 +0000
Message-ID: <130273.rc671747439@nixpkgs.nixlore.dev>
In-Reply-To: <130273.patch.42e69ba13fc6@nixpkgs.nixlore.dev>
References: <130273@nixpkgs.nixlore.dev> <130273.patch.42e69ba13fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130273#discussion_r671747439
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -311,6 +311,13 @@ stdenv.mkDerivation rec {
> [...]
>  
> +    # Manually specify data paths (by default TB attempts to create these in the store)
> +    {
> +      echo "user_pref(\"extensions.torlauncher.toronionauthdir_path\", \"\$HOME/TorBrowser/Data/Tor/onion-auth\");"
> +      echo "user_pref(\"extensions.torlauncher.torrc_path\", \"\$HOME/TorBrowser/Data/Tor/torrc\");"
> +      echo "user_pref(\"extensions.torlauncher.tordatadir_path\", \"\$HOME/TorBrowser/Data/Tor\");"
> +    } >> "\$HOME/TorBrowser/Data/Browser/profile.default/prefs.js"
> +

These paths seem a bit strange since 10.0.18 uses `$HOME/.local/share/tor-browser/TorBrowser/Data/`.
