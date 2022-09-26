From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: support machine protocol
Date: Mon, 26 Sep 2022 09:46:34 +0000
Message-ID: <191713.rc979798392@nixpkgs.nixlore.dev>
In-Reply-To: <191713.rc978876818@nixpkgs.nixlore.dev>
References: <191713@nixpkgs.nixlore.dev> <191713.rc978876818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191713#discussion_r979798392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -670,7 +680,7 @@ in
>          concatMapStrings
>            (machine:
>              (concatStringsSep " " ([
> -              "${optionalString (machine.sshUser != null) "${machine.sshUser}@"}${machine.hostName}"
> +              "${machine.protocol}://${optionalString (machine.sshUser != null) "${machine.sshUser}@"}${machine.hostName}"

hmmm, I workaround this in a hacky way I must admit. We should probably add null/empty string to the enum
