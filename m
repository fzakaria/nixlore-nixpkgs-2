From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/buildbot-master: fix typo in services.buildbot-master.bpPort
Date: Thu, 04 Jun 2020 22:59:08 +0000
Message-ID: <89510.rc435597587@nixpkgs.nixlore.dev>
In-Reply-To: <89510.patch.1fd972bd5059@nixpkgs.nixlore.dev>
References: <89510@nixpkgs.nixlore.dev> <89510.patch.1fd972bd5059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89510#discussion_r435597587
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
> @@ -16,7 +16,7 @@ let
>      factory = util.BuildFactory()
>      c = BuildmasterConfig = dict(
>       workers       = [${concatStringsSep "," cfg.workers}],
> -     protocols     = { 'pb': {'port': ${toString cfg.bpPort} } },
> +     protocols     = { 'pb': {'port': ${cfg.pbPort} } },

`toString` is still needed here when `pbPort` in an int.
