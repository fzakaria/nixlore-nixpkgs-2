From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethercalc: new package and service
Date: Sun, 16 Jan 2022 21:02:08 +0000
Message-ID: <155252.rc785494043@nixpkgs.nixlore.dev>
In-Reply-To: <155252.rc785487143@nixpkgs.nixlore.dev>
References: <155252@nixpkgs.nixlore.dev> <155252.rc785487143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155252#discussion_r785494043
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ethercalc.nix b/nixos/modules/services/web-apps/ethercalc.nix
> @@ -0,0 +1,47 @@
> [...]
> +      description = "Ethercalc service";
> +      wantedBy    = [ "multi-user.target" ];
> +      after       = [ "network.target" ];
> +      serviceConfig = {
> +        DynamicUser    =   true;
> +        ExecStart        = "${cfg.package}/bin/ethercalc --host ${cfg.host} --port ${toString cfg.port}";
> +        Restart          = "always";
> +        StateDirectory   = "ethercalc";

https://0pointer.net/blog/dynamic-users-with-systemd.html

> Of course, such recursive ownership changing (chown()ing) of whole directory trees can become expensive (though according to my experiences, IRL and for most services it's much cheaper than you might think), hence in order to optimize behavior in this regard, the allocation of dynamic UIDs has been tweaked in two ways to avoid the necessity to do this expensive operation in most cases: firstly, when a dynamic UID is allocated for a service an allocation loop is employed that starts out with a UID hashed from the service's name. This means a service by the same name is likely to always use the same numeric UID. That means that a stable service name translates into a stable dynamic UID, and that means recursive file ownership adjustments can be skipped (of course, after validation). Secondly, if the configured state directory already exists, and is owned by a suitable currently unused dynamic UID, it's preferably used above everything else, thus maximizing the chance we can avoid the chown()ing. (That all said, ultimately we have to face it, the currently available UID space of 4K+ is very small still, and conflicts are pretty likely sooner or later, thus a chown()ing has to be expected every now and then when this feature is used extensively).

`DynamicUser` is probably a fine default. If someone is going to make extensive use of this service and it becomes an issue then they might want to tweak it. Perhaps a saying about premature optimization applies here.

... Or maybe the plan is to switch to `redis` in which case a dedicated user is required anyways... 🤷‍♂️
