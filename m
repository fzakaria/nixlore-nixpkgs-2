From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/geoipupdater: Fix initial setup, add stricter security, fix a filename
Date: Mon, 07 Jun 2021 12:19:42 +0000
Message-ID: <126058.rc646534901@nixpkgs.nixlore.dev>
In-Reply-To: <126058.rc646508137@nixpkgs.nixlore.dev>
References: <126058@nixpkgs.nixlore.dev> <126058.rc646508137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126058#discussion_r646534901
X-GitHub-Login: talyz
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

Yeah, you're right, it is. I'll remove it and `DevicePolicy`.
