From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Fri, 06 Jan 2023 13:52:48 +0000
Message-ID: <209192.rc1063451516@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1062951898@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1062951898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1063451516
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

cockpit-bridge is the payload of cockpit

it needs access to the system utilities to do diagnostics and things like that
