From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.vnstat: homedir -> statedir
Date: Wed, 21 Apr 2021 03:03:51 +0000
Message-ID: <119914.c823742722@nixpkgs.nixlore.dev>
In-Reply-To: <119914@nixpkgs.nixlore.dev>
References: <119914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119914#issuecomment-823742722
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i'll go for bonus points

And full bonus points are awarded! :sparkles: :rocket: Great job, and thank you for going the extra mile :smile: 

> and i'm really curious about how to replicate the error i was having in a nixos test...

If you're asking how to write a nixos test that switches from one configuration to another look here:
```
~/nixpkgs (master)> grep -inR switch-to-configuration nixos/tests/                                                                                                                                                                                         
nixos/tests/caddy.nix:77:            "${etagSystem}/bin/switch-to-configuration test >&2"
nixos/tests/caddy.nix:87:            "${justReloadSystem}/bin/switch-to-configuration test >&2"
nixos/tests/containers-reloadable.nix:57:            "${c1System}/bin/switch-to-configuration test >&2",
nixos/tests/containers-reloadable.nix:64:            "${c2System}/bin/switch-to-configuration test >&2",
nixos/tests/radicale.nix:67:      in "${newSystem}/bin/switch-to-configuration test";
nixos/tests/specialisation.nix:27:            "/run/current-system/specialisation/inheritconf/bin/switch-to-configuration test"
nixos/tests/specialisation.nix:38:            "/run/current-system/specialisation/noinheritconf/bin/switch-to-configuration test"
nixos/tests/dhparams.nix:72:      switchCmd = "${toplevel}/bin/switch-to-configuration test";
nixos/tests/nat.nix:102:            "${routerDummyNoNatClosure}/bin/switch-to-configuration test 2>&1"
nixos/tests/nat.nix:109:            "${routerClosure}/bin/switch-to-configuration test 2>&1"
nixos/tests/matrix-appservice-irc.nix:152:              "/run/current-system/specialisation/running/bin/switch-to-configuration test >&2"
nixos/tests/switch-test.nix:23:    # switch-to-configuration is hidden by the success of `tee`.
nixos/tests/switch-test.nix:32:        "${stderrRunner} ${originalSystem}/bin/switch-to-configuration test"
nixos/tests/switch-test.nix:35:        "${stderrRunner} ${otherSystem}/bin/switch-to-configuration test"
nixos/tests/acme.nix:202:      switchToNewServer = "${newServerSystem}/bin/switch-to-configuration test";
nixos/tests/acme.nix:223:              f"/run/current-system/specialisation/{name}/bin/switch-to-configuration test"
nixos/tests/mutable-users.nix:32:            "${immutableSystem}/bin/switch-to-configuration test"
nixos/tests/mutable-users.nix:41:            "${mutableSystem}/bin/switch-to-configuration test"
nixos/tests/systemd-boot.nix:86:      output = machine.succeed("/run/current-system/bin/switch-to-configuration boot")
nixos/tests/nginx-etag.nix:83:        "${newSystem}/bin/switch-to-configuration test >&2"
nixos/tests/firewall.nix:62:        "${newSystem}/bin/switch-to-configuration test 2>&1 | grep -qF firewall.service"
nixos/tests/containers-restart_networking.nix:78:            "${eth1_bridged}/bin/switch-to-configuration test >&2"
nixos/tests/containers-restart_networking.nix:90:    #     client.succeed("${eth1_rstp}/bin/switch-to-configuration test >&2")
nixos/tests/containers-restart_networking.nix:103:            "${originalSystem}/bin/switch-to-configuration test >&2"
nixos/tests/nginx.nix:96:            "${etagSystem}/bin/switch-to-configuration test >&2"
nixos/tests/nginx.nix:104:            "${justReloadSystem}/bin/switch-to-configuration test >&2"
nixos/tests/nginx.nix:112:            "${reloadRestartSystem}/bin/switch-to-configuration test >&2"
nixos/tests/nginx.nix:119:            "${reloadWithErrorsSystem}/bin/switch-to-configuration test >&2"
nixos/tests/nginx.nix:126:            "${reloadWithErrorsSystem}/bin/switch-to-configuration test >&2"
nixos/tests/taskserver.nix:106:    switchToNewServer = "${newServerSystem}/bin/switch-to-configuration test";
```

Are you happy with this PR as is? Should I merge, or is there more you want to do?
