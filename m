From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 10.0.18 -> 10.5.2
Date: Thu, 15 Jul 2021 16:44:30 +0000
Message-ID: <130273.rc670641289@nixpkgs.nixlore.dev>
In-Reply-To: <130273.patch.42e69ba13fc6@nixpkgs.nixlore.dev>
References: <130273@nixpkgs.nixlore.dev> <130273.patch.42e69ba13fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130273#discussion_r670641289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -311,6 +311,11 @@ stdenv.mkDerivation rec {
>      # chance that TBB would continue using old font files.
>      rm -rf "\$HOME/.cache/fontconfig"
>  
> +    # Manually specify data paths (by default TB attempts to create these in the store)
> +    echo "user_pref(\"extensions.torlauncher.toronionauthdir_path\", \"\$HOME/TorBrowser/Data/Tor/onion-auth\");" >> "\$HOME/TorBrowser/Data/Browser/profile.default/prefs.js"
> +    echo "user_pref(\"extensions.torlauncher.torrc_path\", \"\$HOME/TorBrowser/Data/Tor/torrc\");" >> "\$HOME/TorBrowser/Data/Browser/profile.default/prefs.js"
> +    echo "user_pref(\"extensions.torlauncher.tordatadir_path\", \"\$HOME/TorBrowser/Data/Tor\");" >> "\$HOME/TorBrowser/Data/Browser/profile.default/prefs.js"

```suggestion
    {
      echo "user_pref(\"extensions.torlauncher.toronionauthdir_path\", \"\$HOME/TorBrowser/Data/Tor/onion-auth\");"
      echo "user_pref(\"extensions.torlauncher.torrc_path\", \"\$HOME/TorBrowser/Data/Tor/torrc\");"
      echo "user_pref(\"extensions.torlauncher.tordatadir_path\", \"\$HOME/TorBrowser/Data/Tor\");"
    } >> "\$HOME/TorBrowser/Data/Browser/profile.default/prefs.js"
```
