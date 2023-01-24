From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Tue, 24 Jan 2023 16:26:32 +0000
Message-ID: <209192.rc1085576332@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1064042509@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1064042509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1085576332
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,225 @@
> [...]
> +        RestrictAddressFamilies= [ "AF_UNIX" "AF_INET" "AF_INET6" ];
> +        MemoryDenyWriteExecute=true;
> +      };
> +    };
> +
> +    # Translation from $out/lib/systemd/system/cockpit-motd.service
> +    systemd.services."cockpit-motd" = {
> +      path = with pkgs; [ gnused nettools ];

fixed
