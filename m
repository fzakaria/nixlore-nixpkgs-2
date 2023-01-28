From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sat, 28 Jan 2023 12:48:24 +0000
Message-ID: <209192.rc1089727875@nixpkgs.nixlore.dev>
In-Reply-To: <209192.patch.f772d2e69b45@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.patch.f772d2e69b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1089727875
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -0,0 +1,223 @@
> [...]
> +    done
> +
> +    export HOME=$(mktemp -d)
> +
> +    cp node_modules/.package-lock.json package-lock.json
> +
> +    substituteInPlace src/systemd_ctypes/libsystemd.py \
> +      --replace libsystemd.so.0 ${systemd}/lib/libsystemd.so.0

Seems like it would be better to package the upstream version instead and patch this there: https://github.com/allisonkarlitskaya/systemd_ctypes/
