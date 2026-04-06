From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Mon, 06 Apr 2026 11:28:01 +0000
Message-ID: <181866.rc3039203371@nixpkgs.nixlore.dev>
In-Reply-To: <181866.patch.9acdf312fe08@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.patch.9acdf312fe08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r3039203371
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xu/xu4/package.nix b/pkgs/by-name/xu/xu4/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  installPhase = ''
> +    install -D -m 755 src/xu4 $out/share/xu4
> +    install -D -m 644 Ultima-IV.mod $out/share/Ultima-IV.mod
> +    install -D -m 644 U4-Upgrade.mod $out/share/U4-Upgrade.mod
> +    install -D -m 644 render.pak $out/share/render.pak
> +    install -D icons/xu4.png $out/share/icons/hicolor/48x48/apps/xu4.png
> +    install -D -m 644 dist/xu4.desktop $out/share/applications/xu4.desktop
> +    makeWrapper $out/share/xu4 $out/bin/xu4 --chdir $out/share

The main executable is being installed under `$out/share/`, which is intended for architecture-independent data. Suggestion (mandatory): install the binary under `$out/bin` (or `$out/libexec`) and have the wrapper reference that path; keep game assets under `$out/share` as you already do.
```suggestion
    install -D -m 755 src/xu4 $out/libexec/xu4
    install -D -m 644 Ultima-IV.mod $out/share/Ultima-IV.mod
    install -D -m 644 U4-Upgrade.mod $out/share/U4-Upgrade.mod
    install -D -m 644 render.pak $out/share/render.pak
    install -D icons/xu4.png $out/share/icons/hicolor/48x48/apps/xu4.png
    install -D -m 644 dist/xu4.desktop $out/share/applications/xu4.desktop
    makeWrapper $out/libexec/xu4 $out/bin/xu4 --chdir $out/share
```
