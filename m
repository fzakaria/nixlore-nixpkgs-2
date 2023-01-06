From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Fri, 06 Jan 2023 19:17:10 +0000
Message-ID: <209192.rc1063714062@nixpkgs.nixlore.dev>
In-Reply-To: <209192.patch.f772d2e69b45@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.patch.f772d2e69b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1063714062
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +  patches = [
> +    ./nerf-node-modules.patch
> +    ./fix-makefiles.patch
> +  ];
> +
> +  preConfigurePhases = [ "patchCodeImpurities" ];
> +  patchCodeImpurities = ''
> +    patchShebangs tools/escape-to-c

IIRC patchShebangs accepts multiple arguments.

EDIT: yes it does!

> \# Run patch shebangs on a directory or file.
> \# Can take multiple paths as arguments.
> \# patchShebangs [--build | --host] PATH...
> 
> \# Flags:
> \# --build : Lookup commands available at build-time
> \# --host  : Lookup commands available at runtime
>
