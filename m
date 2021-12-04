From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome extension "ddterm" does not work
Date: Sat, 04 Dec 2021 12:01:05 +0000
Message-ID: <125363.c986016146@nixpkgs.nixlore.dev>
In-Reply-To: <125363@nixpkgs.nixlore.dev>
References: <125363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125363#issuecomment-986016146
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the hints folks!  this overlay finally results in working ddterm here:
```
    (self: super: {
      gnomeExtensions = super.gnomeExtensions // {
        ddterm = super.gnomeExtensions.ddterm.overrideAttrs (old: with pkgs; {
          nativeBuildInputs = old.nativeBuildInputs or [] ++ [
            wrapGAppsHook
          ];
          postPatch = old.postPatch or "" + ''
            for file in *.js com.github.amezin.ddterm; do
              substituteInPlace $file --replace "gjs" "${gjs}/bin/gjs"
              substituteInPlace $file --replace "zenity" "${gnome.zenity}/bin/zenity"
            done
          '';
          postFixup = old.postFixup or "" + ''
            wrapGApp "$out/share/gnome-shell/extensions/ddterm@amezin.github.com/com.github.amezin.ddterm" \
              --prefix GI_TYPELIB_PATH : "${lib.makeSearchPath "lib/girepository-1.0" [ vte ]}"
          '';
        });
      };
    })
```
