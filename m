From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polaris: init at 0.13.5
Date: Wed, 06 Jul 2022 01:03:41 +0000
Message-ID: <178052.rc914316237@nixpkgs.nixlore.dev>
In-Reply-To: <178052.rc905707349@nixpkgs.nixlore.dev>
References: <178052@nixpkgs.nixlore.dev> <178052.rc905707349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178052#discussion_r914316237
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/polaris.nix b/nixos/modules/services/misc/polaris.nix
> @@ -0,0 +1,135 @@
> [...]
> +        RestrictSUIDSGID = true;
> +
> +        SystemCallArchitectures = "native";
> +        SystemCallErrorNumber = "EPERM";
> +        SystemCallFilter = [
> +          "@system-service"
> +          "~@cpu-emulation" "~@debug" "~@keyring" "~@memlock" "~@obsolete" "~@privileged" "~@setuid"
> +        ];

I mostly lifted these from the jellyfin module. I did comment the ones implicitly enabled when i switched to DynamicUser.
