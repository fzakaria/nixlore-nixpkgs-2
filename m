From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: add hardening, extensible options, test
Date: Sat, 19 Nov 2022 08:50:36 +0000
Message-ID: <201521.rc1027059496@nixpkgs.nixlore.dev>
In-Reply-To: <201521.rc1027023156@nixpkgs.nixlore.dev>
References: <201521@nixpkgs.nixlore.dev> <201521.rc1027023156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201521#discussion_r1027059496
X-GitHub-Login: hmenke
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

Yes, @NickCao is right. `@system-service` already includes `@resources`. The systemd documentation is not so great there.
