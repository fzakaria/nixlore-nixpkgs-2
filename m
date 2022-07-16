From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-zfs: init at 2.0
Date: Sat, 16 Jul 2022 02:35:25 +0000
Message-ID: <181596.rc922614590@nixpkgs.nixlore.dev>
In-Reply-To: <181596.patch.d4a98a764959@nixpkgs.nixlore.dev>
References: <181596@nixpkgs.nixlore.dev> <181596.patch.d4a98a764959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181596#discussion_r922614590
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios/plugins/zfs.nix b/pkgs/servers/monitoring/nagios/plugins/zfs.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  buildInputs = [ python3 zfs sudo ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    substituteInPlace ${pname}.py \

Remove this reference to `pname`. Use `check_zfs` directly.
