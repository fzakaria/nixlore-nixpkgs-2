From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Sat, 06 Dec 2025 07:29:09 +0000
Message-ID: <126590.c3619687947@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-3619687947
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The downside is that the package now needs to be recompiled on update (taking like 10 minutes on my PC).

Is it possible to patch `qtWrapperArgs` downstream, avoiding the need to rebuild `prev.kdePackages.plasma-workspace`?

---

> We need to overhaul how qt plugins are loaded to resolve this.

Is that being tracked in a separate issue? Any recent developments since last year?

> Edit: that won't help much, since the KDE programs append the env variables... We probably need to make this in the mkBinaryWrapper or better combine the files into one directory and use that instead.

@SuperSandro2000 , I can't find any reference to `mkBinaryWrapper` in nix, aside from this very same ticket:

https://github.com/search?q=language%3Anix+mkBinaryWrapper&type=code

Could you or @K900 point to where such a contribution would be applicable? I'm trying to learn about KDE's build setup.

- https://github.com/NixOS/nixpkgs/blob/master/pkgs/kde/plasma/plasma-workspace/default.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/kde/lib/mk-kde-derivation.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
