From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: refactor mountpoints
Date: Thu, 04 Nov 2021 20:39:15 +0000
Message-ID: <144285.rc743186646@nixpkgs.nixlore.dev>
In-Reply-To: <144285.rc741676192@nixpkgs.nixlore.dev>
References: <144285@nixpkgs.nixlore.dev> <144285.rc741676192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144285#discussion_r743186646
X-GitHub-Login: bachp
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

Changed it to have the whole directory persistent.
