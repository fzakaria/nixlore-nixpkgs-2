From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: fix startup failure caused by improper SystemCallFilter
Date: Sun, 23 Oct 2022 12:20:27 +0000
Message-ID: <197302.rc1002701431@nixpkgs.nixlore.dev>
In-Reply-To: <197302.rc1002670769@nixpkgs.nixlore.dev>
References: <197302@nixpkgs.nixlore.dev> <197302.rc1002670769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197302#discussion_r1002701431
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -116,7 +116,7 @@ in
>          RestrictRealtime = true;
>          RestrictSUIDSGID = true;
>          SystemCallArchitectures = "native";
> -        SystemCallFilter = [ "@system-service" "~@privileged" "~@resources" ];
> +        SystemCallFilter = [ "@system-service" ];

Ah, I think I understand where the confusion stems from.

Systemd in `systemd-analayze security` will complain if we don't deny `@privileged`. I do wonder why that is, because setting up an allow list alone should be sufficient.
