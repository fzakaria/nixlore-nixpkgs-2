From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Sun, 16 Apr 2023 00:45:24 +0000
Message-ID: <169116.rc1167673214@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1167637234@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1167637234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1167673214
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -639,10 +689,52 @@ in {
>        "/etc/profiles/per-user/$USER"
>      ];
>  
> +    # systemd initrd
> +    boot.initrd.systemd = lib.mkIf config.boot.initrd.systemd.enable {
> +      contents = {
> +        "/etc/passwd".text = ''

@mlyxshi That would require having a means of configuring a user's shell and home directory in `boot.initrd.systemd.users`. Given that's a whole new feature, let's save that for a followup PR.
