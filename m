From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/macos-builder: review comments from #206951
Date: Sat, 24 Dec 2022 01:54:30 +0000
Message-ID: <207486.rc1056713299@nixpkgs.nixlore.dev>
In-Reply-To: <207486.patch.6ed75a168dd1@nixpkgs.nixlore.dev>
References: <207486@nixpkgs.nixlore.dev> <207486.patch.6ed75a168dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207486#discussion_r1056713299
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -36,11 +36,14 @@ in
> [...]
>    # server that QEMU provides (normally 10.0.2.3)
> -  networking.nameservers = [ "8.8.8.8" ];
> +  networking.nameservers = let
> +    ns = config.networking.nameservers;
> +  in if ns == [ ] then
> +    [ "8.8.8.8" ]
> +    else
> +     ns;

Wouldn't this trigger infinite recursion?
