From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkeysnail: init at 0.4.0
Date: Wed, 27 Jan 2021 17:16:38 +0000
Message-ID: <110944.rc565488108@nixpkgs.nixlore.dev>
In-Reply-To: <110944.patch.32ec300db413@nixpkgs.nixlore.dev>
References: <110944@nixpkgs.nixlore.dev> <110944.patch.32ec300db413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110944#discussion_r565488108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xkeysnail/default.nix b/pkgs/tools/X11/xkeysnail/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mkdir -p "$out/share"
> +    cp "./example/config.py" "$out/share/config.py"
> +    cp "${./browser-emacs-binding.py}" "$out/share/config-emacs.py"
> +
> +    makeWrapper "$out/bin/xkeysnail" "$out/bin/xkeysnail-example" \
> +      --add-flags "-q" --add-flags "$out/share/config.py"
> +    makeWrapper "$out/bin/xkeysnail" "$out/bin/xkeysnail-browser" \
> +      --add-flags "-q" --add-flags "$out/share/config-emacs.py"

```suggestion
    mkdir -p "$out/share"
    cp ./example/config.py $out/share/config.py
    cp ${./browser-emacs-binding.py} $out/share/config-emacs.py

    makeWrapper $out/bin/xkeysnail $out/bin/xkeysnail-example \
      --add-flags "-q" --add-flags $out/share/config.py
    makeWrapper "$out/bin/xkeysnail" $out/bin/xkeysnail-browser \
      --add-flags "-q" --add-flags $out/share/config-emacs.py
```
