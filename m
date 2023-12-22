From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 22 Dec 2023 11:27:43 +0000
Message-ID: <251687.rc1434978240@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1434837104@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1434837104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1434978240
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,214 @@
> [...]
> +      users.groups.cryptpad = {};
> +
> +      systemd.services.cryptpad = {
> +        description = "Cryptpad service";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "networking.target" ];
> +        serviceConfig = {
> +          User = "cryptpad";

Ah sorry about this it probably warrants a comment -- dynamicuser is unfortunately not compatible with services.systemd.x.confinement

I realize I didn't answer Michael the other day about this -- confinement is something nixos specific, it basically builds a tmpfs root filesystem that only has access to the nixos closures it needs -- so it's like protecthome/protectsystem/etc plus it also makes the service unable to access binaries from other nix store paths (so for example if someone manages RCE on cryptpad they won't get access to coreutils or other unrelated binaries)

If we drop confinement from the module here I'll be happy to just revert to a fixed user in my system config, don't mind me.
