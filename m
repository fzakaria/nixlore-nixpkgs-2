From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/geoipupdater: Fix initial setup, add stricter security, fix a filename
Date: Mon, 07 Jun 2021 11:37:36 +0000
Message-ID: <126058.rc646508137@nixpkgs.nixlore.dev>
In-Reply-To: <126058.patch.7cc39b13b00d@nixpkgs.nixlore.dev>
References: <126058@nixpkgs.nixlore.dev> <126058.patch.7cc39b13b00d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126058#discussion_r646508137
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
> @@ -139,7 +150,40 @@ in
> [...]
> +        SystemCallFilter = [ "@system-service" "~@privileged" "~@resources" ];
> +        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
> +        RestrictRealtime = true;
> +        RestrictNamespaces = true;
> +        MemoryDenyWriteExecute = true;
> +        LockPersonality = true;
> +        SystemCallArchitectures = "native";
> +        DeviceAllow = "";

Isn't this done by `PrivateDevices`?
