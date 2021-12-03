From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome extension "ddterm" does not work
Date: Fri, 03 Dec 2021 11:04:00 +0000
Message-ID: <125363.c985427599@nixpkgs.nixlore.dev>
In-Reply-To: <125363@nixpkgs.nixlore.dev>
References: <125363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125363#issuecomment-985427599
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, VTE is not used by the extension itself. They do [`exec gjs application.js`](https://github.com/amezin/gnome-shell-extension-ddterm/blob/master/com.github.amezin.ddterm#L5) which then [loads](https://github.com/amezin/gnome-shell-extension-ddterm/blob/master/application.js#L25) the required modules at runtime. My patch currently looks like this:

```nix
  (patchExtension "ddterm@amezin.github.com" (old: {
    nativeBuildInputs = old.nativeBuildInputs or [] ++ [
      wrapGAppsHook
    ];
    buildInputs = old.buildInputs or [] ++ [
      glib
      gtk3
      pango
      vte
    ];
    postPatch = ''
      for file in *.js com.github.amezin.ddterm; do
        substituteInPlace $file --replace "gjs" "${gjs}/bin/gjs"
        substituteInPlace $file --replace "zenity" "${zenity}/bin/zenity"
      done
    '';
  }))
```
