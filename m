From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polaris: init at 0.13.5
Date: Fri, 24 Jun 2022 04:31:02 +0000
Message-ID: <178052.rc905707349@nixpkgs.nixlore.dev>
In-Reply-To: <178052.patch.cfd3b6255e28@nixpkgs.nixlore.dev>
References: <178052@nixpkgs.nixlore.dev> <178052.patch.cfd3b6255e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178052#discussion_r905707349
X-GitHub-Login: D4ndellion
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

if you do go with a `dymanicUser` thing some of these are implied and can be removed.
It's great that you've hardened it like this
