From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/public-inbox: use DynamicUser for readers
Date: Fri, 16 Jun 2023 18:40:47 +0000
Message-ID: <234641.rc1232607497@nixpkgs.nixlore.dev>
In-Reply-To: <234641.patch.e3e4975c4954@nixpkgs.nixlore.dev>
References: <234641@nixpkgs.nixlore.dev> <234641.patch.e3e4975c4954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234641#discussion_r1232607497
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -109,7 +109,6 @@ let
>        SystemCallArchitectures = "native";
>  
>        # The following options are redundant when confinement is enabled
> -      RootDirectory = "/var/empty";

Correct, `RootDirectory` is basically a `chroot` in the host namespace, while `TemporaryFileSystem` creates a dedicated mount namespace.
