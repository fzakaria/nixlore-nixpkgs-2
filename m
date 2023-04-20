From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Thu, 20 Apr 2023 12:31:24 +0000
Message-ID: <184586.rc1172518892@nixpkgs.nixlore.dev>
In-Reply-To: <184586.rc1155180211@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev> <184586.rc1155180211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r1172518892
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sftpgo.nix b/nixos/modules/services/web-apps/sftpgo.nix
> @@ -0,0 +1,377 @@
> [...]
> +          SystemCallFilter = "~@clock @cpu-emulation @debug @mount @obsolete @reboot @swap @privileged @resources";
> +          UMask = "0077";
> +        } // optionalAttrs hasPrivilegedPorts {
> +          AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> +        })
> +        (mkIf (cfg.dataDir == "/var/lib/sftpgo") {
> +          StateDirectory = "sftpgo";
> +        })

Updated. Looking better now?
