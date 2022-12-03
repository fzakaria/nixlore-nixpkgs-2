From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnvim: 0.1.6 -> 0.3.1
Date: Sat, 03 Dec 2022 16:01:28 +0000
Message-ID: <204082.c1336188844@nixpkgs.nixlore.dev>
In-Reply-To: <204082@nixpkgs.nixlore.dev>
References: <204082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204082#issuecomment-1336188844
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> works on linux but other platforms dont like the change

gnvim-unwrapped builds, the problem is the [wrapper](https://github.com/NixOS/nixpkgs/blob/9eafc501b3c4294d23c137bf615fee28c3045d4e/pkgs/applications/editors/neovim/gnvim/wrapper.nix)

imo the `gnvim.app` is an artifact from the time where gnvim depended on webkitgtk, and is not needed anymore. So I'd replace the wrapper with something like

```
buildCommand = ''
    makeWrapper '${gnvim-unwrapped}/bin/gnvim' "$out/bin/gnvim" \
      --prefix PATH : "${neovim}/bin" \
      --set GNVIM_RUNTIME_PATH "${gnvim-unwrapped}/share/gnvim/runtime"
    mkdir -p "$out/share"
  '' + lib.optionalString (!stdenv.isDarwin) ''
    ln -s '${gnvim-unwrapped}/share/icons' "$out/share/icons"
    # copy and fix .desktop file
    cp -r '${gnvim-unwrapped}/share/applications' "$out/share/applications"
    # Sed needs a writable directory to do inplace modifications
    chmod u+rw "$out/share/applications"
    sed -e "s|Exec=.\\+gnvim\\>|Exec=gnvim|" -i $out/share/applications/*.desktop
  '';
```

That should at least make the build process happy
