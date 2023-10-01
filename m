From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: don't implicitly map missing user groups to `nogroup`
Date: Sun, 01 Oct 2023 17:11:37 +0000
Message-ID: <258363.rc1342163181@nixpkgs.nixlore.dev>
In-Reply-To: <258363.rc1342153316@nixpkgs.nixlore.dev>
References: <258363@nixpkgs.nixlore.dev> <258363.rc1342153316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258363#discussion_r1342163181
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -449,6 +449,8 @@ let
>    gidsAreUnique = idsAreUnique (filterAttrs (n: g: g.gid != null) cfg.groups) "gid";
>    sdInitrdUidsAreUnique = idsAreUnique (filterAttrs (n: u: u.uid != null) config.boot.initrd.systemd.users) "uid";
>    sdInitrdGidsAreUnique = idsAreUnique (filterAttrs (n: g: g.gid != null) config.boot.initrd.systemd.groups) "gid";
> +  groupNames = lib.attrValues (lib.mapAttrs (n: g: g.name) cfg.groups);

Updated, thanks!
