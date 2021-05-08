From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/znc: harden systemd unit
Date: Sat, 08 May 2021 20:53:03 +0000
Message-ID: <122241.rc628795312@nixpkgs.nixlore.dev>
In-Reply-To: <122241.patch.5986f233a6e7@nixpkgs.nixlore.dev>
References: <122241@nixpkgs.nixlore.dev> <122241.patch.5986f233a6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122241#discussion_r628795312
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
> @@ -251,13 +251,41 @@ in
> [...]
> +        RemoveIPC = true;
> +        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [ "@system-service" "~@privileged" "~@resources" ];
> +        UMask = "0027";

I think znc creates files with umask 0077 by default, so maybe we should set the same? I don't understand why people do that: It's useful to have a way to give a process (e.g. a backup program) just read access by using the group.
