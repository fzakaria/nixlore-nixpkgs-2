From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sun, 05 Feb 2023 16:21:45 +0000
Message-ID: <209192.rc1096734184@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1089727875@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1089727875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1096734184
X-GitHub-Login: lucasew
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

I'm using the upstream specified version to avoid breakage oportunities. If they do this wrong then it's their problem.
