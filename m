From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dex: fix start with latest systemd update
Date: Thu, 05 Oct 2023 09:07:54 +0000
Message-ID: <258853.rc1347066690@nixpkgs.nixlore.dev>
In-Reply-To: <258853.patch.39e1727f0f01@nixpkgs.nixlore.dev>
References: <258853@nixpkgs.nixlore.dev> <258853.patch.39e1727f0f01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258853#discussion_r1347066690
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dex.nix b/nixos/modules/services/web-apps/dex.nix
> @@ -121,9 +121,7 @@ in
>          RestrictSUIDSGID = true;
>          SystemCallArchitectures = "native";
>          SystemCallFilter = [ "@system-service" "~@privileged @setuid @keyring" ];
> -        TemporaryFileSystem = "/:ro";

When we remove this we can probably enable ProtectSystem again.
