From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirt: Do not add autostart network
Date: Thu, 18 Aug 2022 12:33:33 +0000
Message-ID: <186358.rc949076635@nixpkgs.nixlore.dev>
In-Reply-To: <186358.rc948598160@nixpkgs.nixlore.dev>
References: <186358@nixpkgs.nixlore.dev> <186358.rc948598160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186358#discussion_r949076635
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -293,7 +293,7 @@ in
>          # Copy default libvirt network config .xml files to /var/lib
>          # Files modified by the user will not be overwritten
>          for i in $(cd ${cfg.package}/var/lib && echo \
> -            libvirt/qemu/networks/*.xml libvirt/qemu/networks/autostart/*.xml \

Yes, that’s definitely possible, and seems like it would be fine. Though I do think there's some value in reducing the amount of ad-hoc state management like this. There are likely cases where the user may still end up fighting it depending on how they do their own state management for libvirt. Since there’s precedence in other distros for not creating the autostart network by default, I lean towards removing it. Alternatively, could add an option.
