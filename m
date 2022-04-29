From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-mimir: add initial module
Date: Fri, 29 Apr 2022 07:47:42 +0000
Message-ID: <170829.c1112975777@nixpkgs.nixlore.dev>
In-Reply-To: <170829@nixpkgs.nixlore.dev>
References: <170829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170829#issuecomment-1112975777
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks a lot like what I was writing already :).  Although I also added the following to the config attribute.
```nix
{
    systemd.tmpfiles.rules = [
      "d ${cfg.dataDir}/rules 0755 ${cfg.user} ${cfg.group}"
      "d ${cfg.dataDir}/tsdb-sync 0755 ${cfg.user} ${cfg.group}"
    ];
}
```
Otherwise mimir would complain about it not finding those directories. Maybe we can get the directories that have to be created from the `configuration` attribute?

---
Maybe we could brainstorm together about how are we going to handle mimir in its [microserverices mode](https://grafana.com/docs/mimir/latest/operators-guide/architecture/deployment-modes/#microservices-mode). Since, with this module, it's currently only capable of being deployed in its [monolith mode](https://grafana.com/docs/mimir/latest/operators-guide/architecture/deployment-modes/#monolithic-mode). My initial idea was the following.

Have a list of strings that indicate what components will be enabled e.g.
```nix
{
    services.mimir = {
        enable = true;
        components = [ "ingester" "distributor" ];
    };
}
```

And then based from that list deploy multiple systemd services representing one component. But perhaps it isn't a good idea to define multiple systemd services per NixOS module.

Or we can enable components depending on whats in the `configuration` attribute. E.g. if  `configuration.compactor` exists, we know the compactor has to be enabled.

Or we could just ignore the micro services mode altogether :). If we implement it however, we'd also have to take a look at the [Loki NixOS module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/loki.nix). As both [architectures are quite similar](https://grafana.com/docs/loki/latest/fundamentals/architecture/components/).
