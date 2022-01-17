From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/elasticsearch: fix crashes on large datanodes
Date: Mon, 17 Jan 2022 14:43:21 +0000
Message-ID: <153596.rc786069214@nixpkgs.nixlore.dev>
In-Reply-To: <153596.rc785469028@nixpkgs.nixlore.dev>
References: <153596@nixpkgs.nixlore.dev> <153596.rc785469028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153596#discussion_r786069214
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
> @@ -163,6 +175,8 @@ in
>          User = "elasticsearch";
>          PermissionsStartOnly = true;
>          LimitNOFILE = "1024000";
> +        Restart = "always";
> +        TimeoutStartSec = "infinity";

If we set an arbitrary value here, perfectly functional clusters will fail to start. I think the more proper solution here is to make ES a "notify" type service like on other distros. I'll try to make those changes and update this PR.
https://github.com/elastic/elasticsearch/blob/master/distribution/packages/src/common/systemd/elasticsearch.service

That being said, setting arbitrary timeouts isn't the right thing to do here. It causes unnecessary confusion for anyone that has large/slow nodes. For example, some nodes I manage have startup times of over 15 minutes. Someone else might have to deal with even slower nodes. Short of converting to notify, a timeout of infinity most closely resembles the behavior of elasticsearch in upstream packages.
