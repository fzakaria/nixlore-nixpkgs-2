From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: fix startup failure caused by improper SystemCallFilter
Date: Sun, 23 Oct 2022 12:34:13 +0000
Message-ID: <197302.rc1002703286@nixpkgs.nixlore.dev>
In-Reply-To: <197302.rc1002670769@nixpkgs.nixlore.dev>
References: <197302@nixpkgs.nixlore.dev> <197302.rc1002670769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197302#discussion_r1002703286
X-GitHub-Login: MidAutumnMoon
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

Anyway, I've added `~@privileged` back.
