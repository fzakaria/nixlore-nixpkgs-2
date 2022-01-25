From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/elasticsearch: fix crashes on large datanodes
Date: Tue, 25 Jan 2022 18:53:08 +0000
Message-ID: <153596.rc792024777@nixpkgs.nixlore.dev>
In-Reply-To: <153596.rc785469028@nixpkgs.nixlore.dev>
References: <153596@nixpkgs.nixlore.dev> <153596.rc785469028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153596#discussion_r792024777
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

I did some more digging, the [class](https://github.com/elastic/elasticsearch/blob/7f81877ce0ca6b2995bdb988b73609fdee0f82d6/modules/systemd/src/main/java/org/elasticsearch/systemd/SystemdPlugin.java) that makes systemd notify wok is not present in the tarball release of elasticsearch. Looks like the best way to deal with this is to set TimeoutStartSec to infinity, as done in this PR.
