From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: systemd hardening
Date: Sat, 04 Dec 2021 12:57:49 +0000
Message-ID: <148543.rc762424226@nixpkgs.nixlore.dev>
In-Reply-To: <148543.rc762420351@nixpkgs.nixlore.dev>
References: <148543@nixpkgs.nixlore.dev> <148543.rc762420351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148543#discussion_r762424226
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -98,17 +98,52 @@ in {
> [...]
>          StateDirectoryMode = "0700";
> -        PrivateDevices = true;
> -        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6";
>          SystemCallArchitectures = "native";
> -        Restart = "on-abort";
> +        SystemCallFilter = [
> +          "@system-service"
> +          "~@privileged @resources"

Looks like one of these: https://gitlab.nic.cz/search?group_id=91&project_id=2&repository_ref=&scope=blobs&search=pthread_setaffinity_np&snippets=false
