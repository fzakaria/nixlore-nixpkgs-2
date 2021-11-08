From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/collectd: give plugins option a mergeable type
Date: Mon, 08 Nov 2021 13:07:29 +0000
Message-ID: <141551.rc744706415@nixpkgs.nixlore.dev>
In-Reply-To: <141551.patch.19fc2904f335@nixpkgs.nixlore.dev>
References: <141551@nixpkgs.nixlore.dev> <141551.patch.19fc2904f335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141551#discussion_r744706415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/collectd.nix b/nixos/modules/services/monitoring/collectd.nix
> @@ -98,7 +98,7 @@ in {
>        description = ''
>          Attribute set of plugin names to plugin config segments
>        '';
> -      type = types.attrsOf types.str;
> +      type = attrsOf lines;

Does it make sense to merge cpu, memory and network?

```
Server 192.168.1.1 25826
Server 192.168.1.2 25826
Server 192.168.1.3 25826
```
