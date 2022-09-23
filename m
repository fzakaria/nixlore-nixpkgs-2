From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: support machine protocol
Date: Fri, 23 Sep 2022 16:54:02 +0000
Message-ID: <191713.rc978876818@nixpkgs.nixlore.dev>
In-Reply-To: <191713.patch.a7a94811e3ee@nixpkgs.nixlore.dev>
References: <191713@nixpkgs.nixlore.dev> <191713.patch.a7a94811e3ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191713#discussion_r978876818
X-GitHub-Login: misuzu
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

This kinda breaks my workflow. Could we do `
"${optionalString (machine.protocol != "ssh") "${machine.protocol}://"}${optionalString (machine.sshUser != null) "${machine.sshUser}@"}${machine.hostName}"` instead?
