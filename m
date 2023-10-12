From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dex: fix start with latest systemd update
Date: Thu, 12 Oct 2023 22:34:40 +0000
Message-ID: <258853.rc1357508184@nixpkgs.nixlore.dev>
In-Reply-To: <258853.rc1347066690@nixpkgs.nixlore.dev>
References: <258853@nixpkgs.nixlore.dev> <258853.rc1347066690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258853#discussion_r1357508184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dex.nix b/nixos/modules/services/web-apps/dex.nix
> @@ -121,9 +121,7 @@ in
>          RestrictSUIDSGID = true;
>          SystemCallArchitectures = "native";
>          SystemCallFilter = [ "@system-service" "~@privileged @setuid @keyring" ];
> -        TemporaryFileSystem = "/:ro";

Quickly tested on a system and seems to work.
