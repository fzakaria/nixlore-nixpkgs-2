From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sat, 07 Jan 2023 14:45:43 +0000
Message-ID: <209192.rc1064011816@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1062951898@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1062951898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1064011816
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -0,0 +1,146 @@
> [...]
> +  fixupPhase = ''
> +    patchShebangs $out/libexec/cockpit-certificate-helper
> +    patchShebangs $out/share/cockpit/motd/update-motd
> +    PATH=${python3Packages.python.withPackages (p: with p;[ pygobject3 ])}/bin patchShebangs $out/libexec/cockpit-client
> +    patchShebangs $out/libexec/cockpit-desktop
> +
> +    wrapProgram $out/bin/cockpit-bridge \
> +      --suffix LD_LIBRARY_PATH : /run/current-system/sw/lib \

I added that because at first I packaged it as python library because of the pyproject.toml file but now I realized that the wrapper is not necessary.
