From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zim: install desktop application icon
Date: Tue, 06 Jun 2023 20:48:48 +0000
Message-ID: <231952.rc1220335946@nixpkgs.nixlore.dev>
In-Reply-To: <231952.rc1219970256@nixpkgs.nixlore.dev>
References: <231952@nixpkgs.nixlore.dev> <231952.rc1219970256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231952#discussion_r1220335946
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zim/default.nix b/pkgs/applications/office/zim/default.nix
> @@ -27,6 +27,18 @@ python3Packages.buildPythonApplication rec {
> [...]
> +      for img in *.{png,svg}; do
> +        size=''${img#zim}
> +        size=''${size%.png}
> +        size=''${size%.svg}
> +        dimensions="''${size}x''${size}"
> +        mkdir -p $out/share/icons/hicolor/$dimensions/apps
> +        cp $img $out/share/icons/hicolor/$dimensions/apps/${pname}.png
> +      done)

I much prefer `cd` in a subshell in shell scripts, so I would like to keep this bit as it is if that's OK.
