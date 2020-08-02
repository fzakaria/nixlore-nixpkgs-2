From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Sun, 02 Aug 2020 06:41:41 +0000
Message-ID: <94291.rc464039492@nixpkgs.nixlore.dev>
In-Reply-To: <94291.patch.31ce2636a421@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.patch.31ce2636a421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r464039492
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -431,28 +493,39 @@ in
> [...]
> +        RestrictAddressFamilies = [ "AF_UNIX AF_INET AF_INET6" ];
>          LockPersonality = true;
> +        MemoryDenyWriteExecute = true;
>          RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
>          PrivateMounts = true;
> -        PrivateUsers = true;
> -        MemoryDenyWriteExecute = true;

Does gittea use any jit compilers, or is it because it can execute other scripts?
