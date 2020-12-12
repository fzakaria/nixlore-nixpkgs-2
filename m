From: "siscia" <siscia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autogen fail to build outside /nix/store
Date: Sat, 12 Dec 2020 16:15:58 +0000
Message-ID: <106165.c743778581@nixpkgs.nixlore.dev>
In-Reply-To: <106165@nixpkgs.nixlore.dev>
References: <106165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106165#issuecomment-743778581
X-GitHub-Login: siscia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I got around the issue with a simple overlay.

Either I am missing something or the recipe is somehow shallow.

In order to fix the issue I have created a file in `~/.config/nixpkgs/overlays/redbeardlab.nix` with this content:

```
self: super: {
        autogen = super.autogen.overrideAttrs ( old: {
                postInstall = old.postInstall + ''
                        for f in "$bin"/bin/*; do
                                local nrp="$(patchelf --print-rpath "$f" | sed -E 's@(:|^)'$TEMP'[^:]*:@\1@g')"
                                patchelf --set-rpath "$nrp" "$f"
                        done
                '';
        });
}
```

For me we can close, I will make a PR to the channel.
