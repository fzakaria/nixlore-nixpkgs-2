From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding a frp client and server module with a test
Date: Sat, 03 Jun 2023 07:56:29 +0000
Message-ID: <235419.rc1215315591@nixpkgs.nixlore.dev>
In-Reply-To: <235419.patch.78e92fc63f19@nixpkgs.nixlore.dev>
References: <235419@nixpkgs.nixlore.dev> <235419.patch.78e92fc63f19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235419#discussion_r1215315591
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp-client.nix b/nixos/modules/services/networking/frp-client.nix
> @@ -0,0 +1,82 @@
> [...]
> +          RestrictAddressFamilies = [ "AF_UNIX" "AF_INET AF_INET6" ];
> +          LockPersonality = true;
> +          MemoryDenyWriteExecute = true;
> +          RestrictRealtime = true;
> +          RestrictSUIDSGID = true;
> +          PrivateMounts = true;
> +          SystemCallArchitectures = "native";
> +          SystemCallFilter = "~@clock @privileged @cpu-emulation @debug @keyring @module @mount @obsolete @raw-io @reboot @setuid @swap";

Why do you write it this way, which is different from the convention like this https://github.com/NixOS/nixpkgs/blob/e635192892f5abbc2289eaac3a73cdb249abaefd/nixos/modules/services/hardware/kanata.nix#L131
