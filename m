From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/elasticsearch: fix crashes on large datanodes
Date: Sun, 16 Jan 2022 16:57:36 +0000
Message-ID: <153596.rc785469028@nixpkgs.nixlore.dev>
In-Reply-To: <153596.patch.420f522dfaf3@nixpkgs.nixlore.dev>
References: <153596@nixpkgs.nixlore.dev> <153596.patch.420f522dfaf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153596#discussion_r785469028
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

Can we set this to something like 2 or 5 or 10 minutes instead forever?
