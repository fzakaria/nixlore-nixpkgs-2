From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add module support to gnome-panel for installing applets
Date: Tue, 01 Jun 2021 09:35:27 +0000
Message-ID: <125180.c851981808@nixpkgs.nixlore.dev>
In-Reply-To: <125180@nixpkgs.nixlore.dev>
References: <125180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125180#issuecomment-851981808
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar 

I tried
```
            dontUnpack = true;
            dontConfigure = true;
            dontBuild = true;

            installPhase = ''
              makeWrapper ${executableUnwrapped} $out \
                "''${gappsWrapperArgs[@]}" \
                --set NIX_GNOME_PANEL_MODULESDIR ${panelModulesEnv}/lib/gnome-panel/modules \
                --prefix XDG_DATA_DIRS : "${wmApplication}/share:${gnomeSession}/share"
            '';
```

But I got the same wrapped result. `gappsWrapperArgs` doesn't seem to do anything with `XDG_DATA_DIRS`.
