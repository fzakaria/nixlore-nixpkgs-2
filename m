From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: fix startup failure caused by improper SystemCallFilter
Date: Sun, 23 Oct 2022 09:14:31 +0000
Message-ID: <197302.rc1002672726@nixpkgs.nixlore.dev>
In-Reply-To: <197302.rc1002670769@nixpkgs.nixlore.dev>
References: <197302@nixpkgs.nixlore.dev> <197302.rc1002670769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197302#discussion_r1002672726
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

`@system-service` won’t let these syscalls be usable , if I’ve read the systemd document correctly.
