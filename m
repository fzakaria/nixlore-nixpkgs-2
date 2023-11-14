From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.1.9 -> 4.2.1
Date: Tue, 14 Nov 2023 00:42:16 +0000
Message-ID: <251950.rc1391850093@nixpkgs.nixlore.dev>
In-Reply-To: <251950.patch.c82195d9e82b@nixpkgs.nixlore.dev>
References: <251950@nixpkgs.nixlore.dev> <251950.patch.c82195d9e82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251950#discussion_r1391850093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -191,18 +224,13 @@ in {
> [...]
>          description = lib.mdDoc ''
> -          Processes used by the mastodon-streaming service.
> -          Defaults to the number of CPU cores minus one.
> +          Number of processes used by the mastodon-streaming service.
> +          Recommended is the amount of your CPU cores minus one.
>          '';
> -        type = lib.types.nullOr lib.types.int;
> -        default = null;

Shouldn't we set some default here to not generate?

```
error: The option `services.mastodon.streamingProcesses' is used but not defined.
```
