From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/elasticsearch: fix crashes on large datanodes
Date: Sat, 29 Jan 2022 14:17:55 +0000
Message-ID: <153596.rc795058739@nixpkgs.nixlore.dev>
In-Reply-To: <153596.rc785469028@nixpkgs.nixlore.dev>
References: <153596@nixpkgs.nixlore.dev> <153596.rc785469028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153596#discussion_r795058739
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

I agree with you that finite timeouts make sense for a lot of services, especially when they're just a minor component on a machine. But typically, you would run Elasticsearch on dedicated nodes.

> If it normally takes 15 minutes to boot up, you can set the timeout to 30 or 60 minutes if you want to be sure but after that you want to check why it is taking so long, instead of waiting another X hours after someone noticed.

If you were to monitor the health of your ES cluster through, say, the prometheus node exporter, you would add a check for whether the elasticsearch service is in "active" state. The way this module is set up, you will know if ES is not up. If the ES process gets stuck indefinitely during startup, a restart probably won't fix the issue. For someone trying to investigate the issue, it's far more helpful to have the affected process stay the way it is.

> if it is already taking two days to start I do not think it will start at all and someone should investigate why it is taking so much longer than normal

Agreed, unusually long startup times need to be investigated. But trying to bring attention to unusually long startup times by killing the service rather than simply looking at the unusually long startup time is... unusual.

I understand where you're coming from, but I disagree with you on how to handle a slow/hung elasticsearch instance. Restarting a slow process isn't "predictable and reliable service management". I'll add an option to change the start timeout, but it ought to default to infinity.
