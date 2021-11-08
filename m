From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/collectd: give plugins option a mergeable type
Date: Mon, 08 Nov 2021 13:06:54 +0000
Message-ID: <141551.rc744705982@nixpkgs.nixlore.dev>
In-Reply-To: <141551.patch.19fc2904f335@nixpkgs.nixlore.dev>
References: <141551@nixpkgs.nixlore.dev> <141551.patch.19fc2904f335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141551#discussion_r744705982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/collectd.nix b/nixos/modules/services/monitoring/collectd.nix
> @@ -49,15 +49,15 @@ in {
>        description = ''
>          Which collectd package to use.
>        '';
> -      type = types.package;
> +      type = package;

I think this is causing the ofborg eval error because it prefers the package variable from the let in.
