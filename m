From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foo2zjs: add hbpl1 printers support
Date: Tue, 16 Nov 2021 17:34:15 +0000
Message-ID: <139763.rc750511250@nixpkgs.nixlore.dev>
In-Reply-To: <139763@nixpkgs.nixlore.dev>
References: <139763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139763#discussion_r750511250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/daemon.nix b/pkgs/tools/networking/opensnitch/daemon.nix
> @@ -39,7 +41,7 @@ buildGoModule rec {
>        --replace "/usr/local/bin/opensnitchd" "$out/bin/opensnitchd" \
>        --replace "/etc/opensnitchd/rules" "/var/lib/opensnitch/rules" \
>        --replace "/bin/mkdir" "${coreutils}/bin/mkdir"
> -    sed -i '/\[Service\]/a Environment=PATH=${iptables}/bin' $out/lib/systemd/system/opensnitchd.service
> +    sed -i '/\[Service\]/a Environment="PATH=${iptables}/bin:${coreutils}/bin:${iptables}/sbin:${coreutils}/sbin:${findutils}/bin:${systemd}/sbin"' $out/lib/systemd/system/opensnitchd.service

Please use makeBinPath.
