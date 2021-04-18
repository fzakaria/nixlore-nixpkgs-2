From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-git: init at 0.6.4
Date: Sun, 18 Apr 2021 06:45:32 +0000
Message-ID: <119642.rc615351663@nixpkgs.nixlore.dev>
In-Reply-To: <119642.rc615333588@nixpkgs.nixlore.dev>
References: <119642@nixpkgs.nixlore.dev> <119642.rc615333588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119642#discussion_r615351663
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/export-templates.nix b/pkgs/development/tools/godot/export-templates.nix
> @@ -0,0 +1,17 @@
> [...]
> +godot.overrideAttrs (oldAttrs: rec {
> +  pname = "godot-export-templates";
> +  sconsFlags = "target=release platform=x11 tools=no";
> +  installPhase = ''
> +    # The godot export command expects the export templates at
> +    # .../share/godot/templates/3.2.3.stable with 3.2.3 being the godot version.
> +    mkdir -p "$out/share/godot/templates/${oldAttrs.version}.stable"
> +    cp bin/godot.x11.opt.64 $out/share/godot/templates/${oldAttrs.version}.stable/linux_x11_64_release

I'm running sway as my "daily driver" - there it works fine (running with XWayland, confirmed that with `xeyes`).
