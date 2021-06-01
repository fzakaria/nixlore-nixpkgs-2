From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zabbix.agent2:_create_a_symlink_which_is_compat?= =?utf-8?q?ible_with_the_zabbixAg=E2=80=A6?=
Date: Tue, 01 Jun 2021 18:29:57 +0000
Message-ID: <125266.rc643385995@nixpkgs.nixlore.dev>
In-Reply-To: <125266.rc643381248@nixpkgs.nixlore.dev>
References: <125266@nixpkgs.nixlore.dev> <125266.rc643381248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125266#discussion_r643385995
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/agent2.nix b/pkgs/servers/monitoring/zabbix/agent2.nix
> @@ -46,8 +46,13 @@ import ./versions.nix ({ version, sha256 }:
> [...]
>      installPhase = ''
> +      mkdir -p $out/sbin
> +
>        install -Dm0644 src/go/conf/zabbix_agent2.conf $out/etc/zabbix_agent2.conf
>        install -Dm0755 src/go/bin/zabbix_agent2 $out/bin/zabbix_agent2
> +
> +      # create a symlink which is compatible with the zabbixAgent module
> +      ln -s $out/bin/zabbix_agent2 $out/sbin/zabbix_agentd

The module is specifically looking for `sbin/`:
https://github.com/NixOS/nixpkgs/blob/d25ea6a0d2a847fb52131da546f2a866656fbafa/nixos/modules/services/monitoring/zabbix-agent.nix#L163
