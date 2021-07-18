From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 10.0.18 -> 10.5.2
Date: Sun, 18 Jul 2021 08:25:15 +0000
Message-ID: <130273.rc671804993@nixpkgs.nixlore.dev>
In-Reply-To: <130273.rc671747439@nixpkgs.nixlore.dev>
References: <130273@nixpkgs.nixlore.dev> <130273.rc671747439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130273#discussion_r671804993
X-GitHub-Login: FliegendeWurst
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

`$HOME` is set like this in the script:

```
# Enter local state directory.
REAL_HOME=\$HOME
TBB_HOME=\''${TBB_HOME:-''${XDG_DATA_HOME:-\$REAL_HOME/.local/share}/tor-browser}
HOME=\$TBB_HOME
```

So it does use `~/.local/share/tor-browser/TorBrowser/Data/Tor`.
