From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: add hardening, extensible options, test
Date: Sat, 19 Nov 2022 03:02:09 +0000
Message-ID: <201521.rc1027023156@nixpkgs.nixlore.dev>
In-Reply-To: <201521.patch.aeb5a692c34b@nixpkgs.nixlore.dev>
References: <201521@nixpkgs.nixlore.dev> <201521.patch.aeb5a692c34b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201521#discussion_r1027023156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -80,16 +97,33 @@ in {
> [...]
> +        ProtectSystem = "strict";
> +        RemoveIPC = true;
> +        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [ "@system-service @resources" "~@privileged @obsolete" ];

Isn't @resources crashing with go 1.19?
