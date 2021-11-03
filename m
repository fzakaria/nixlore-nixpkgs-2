From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: refactor mountpoints
Date: Wed, 03 Nov 2021 07:46:10 +0000
Message-ID: <144285.rc741676192@nixpkgs.nixlore.dev>
In-Reply-To: <144285.patch.d29948501381@nixpkgs.nixlore.dev>
References: <144285@nixpkgs.nixlore.dev> <144285.patch.d29948501381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144285#discussion_r741676192
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -210,7 +175,27 @@ in
>          SystemCallFilter = [ "@system-service" ];
>  
>          # Required for ProtectSystem=strict
> -        BindPaths = [ stateDir ];
> +        TemporaryFileSystem = [
> +          "${stateDir}:rw"

would prefer to retain the current behaviour where unifi has all of stateDir to munge around in. it's not entirely clear that unifi will not dump persistent data into there, losing it on restart may not be that great.
