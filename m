From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{listmonk,croc,galene}: set proper SystemCallFilter
Date: Tue, 25 Oct 2022 06:28:34 +0000
Message-ID: <197657.rc1004054681@nixpkgs.nixlore.dev>
In-Reply-To: <197657.patch.d3a95ce32c6d@nixpkgs.nixlore.dev>
References: <197657@nixpkgs.nixlore.dev> <197657.patch.d3a95ce32c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197657#discussion_r1004054681
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
> @@ -202,7 +202,7 @@ in {
>          NoNewPrivileges = true;
>          CapabilityBoundingSet = "";
>          SystemCallArchitecture = "native";
> -        SystemCallFilter = [ "@system-service" "~@privileged" "@resources" ];

`@resources` acts as an allowlist, so I think we should keep the `@resources`. After all, we now want to allow Go binaries to use `@resources`, but this config already did that.
