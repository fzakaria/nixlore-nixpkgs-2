From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/elasticsearch: fix crashes on large datanodes
Date: Wed, 26 Jan 2022 11:17:16 +0000
Message-ID: <153596.rc792536468@nixpkgs.nixlore.dev>
In-Reply-To: <153596.rc785469028@nixpkgs.nixlore.dev>
References: <153596@nixpkgs.nixlore.dev> <153596.rc785469028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153596#discussion_r792536468
X-GitHub-Login: SuperSandro2000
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

What about 1h, 6h or 24h? Infinity is infinite to long.
