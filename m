From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS modules: chmod leaves opportunity to leak secrets
Date: Fri, 30 Apr 2021 16:36:46 +0000
Message-ID: <121293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121293
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`touch`, `cp`, etc. followed by `chmod` leaves an opportunity to leak secrets as explained in https://github.com/NixOS/nixpkgs/issues/121288. `install -m` does the same, but in one command. Use `umask` instead.
The following modules might be affected:

- [x] `nixos/modules/services/amqp/rabbitmq.nix` (@binarin @edef1c @roberth) #284117
- [x] `nixos/modules/services/monitoring/zabbix-proxy.nix` and `nixos/modules/services/monitoring/zabbix-server.nix` (@aanderse) #284122
- [x] `nixos/modules/services/continuous-integration/buildkite-agents.nix` (https://github.com/NixOS/nixpkgs/pull/121667)
- [x] `nixos/modules/services/scheduling/atd.nix` (https://github.com/NixOS/nixpkgs/pull/121394)
- [x] `nixos/modules/services/games/terraria.nix` (@evanjs @dasJ) #286356
- [ ] `nixos/modules/services/misc/redmine.nix` (@aanderse @zimbatm)
- [x] `nixos/modules/services/misc/gogs.nix` (@braunse @Ekleog) #286362
- [x] `nixos/modules/services/misc/gitea.nix` (#121299)
- [x] `nixos/modules/services/computing/slurm/slurm.nix` (@markuskowa) #121336
- [x] ~~`nixos/modules/services/web-apps/restya-board.nix`~~ (@nek0) #282971
- [ ] `nixos/modules/services/web-apps/wordpress.nix` (@jsamsa @mmilata) #290018
- [x] `nixos/modules/services/web-apps/jitsi-meet.nix` (@mmilata @petabyteboy @ryantm) #325637
- [ ] `nixos/modules/services/web-apps/mattermost.nix` (@jslight90 @ryantm)
- [x] `nixos/modules/services/web-apps/bookstack.nix` (https://github.com/NixOS/nixpkgs/pull/119325)
- [ ] `nixos/modules/services/web-apps/engelsystem.nix` (@Kloenk)
- [x] `nixos/modules/services/web-apps/sogo.nix` (@ajs124) #325644
- [x] `nixos/modules/services/web-apps/keycloak.nix` () #121778
- [ ] `nixos/modules/services/networking/xrdp.nix` (@telotortium)
- [x] `nixos/modules/services/networking/firefox/sync-server.nix` (@Nadrieril) f8b4cf08fecdd4caa638ce5d00ac5b583308dafb
- [x] `nixos/modules/services/networking/pptpd.nix` (@obadz) #308085
- [x] `nixos/modules/services/networking/bee.nix` (@attila-lendvai) #325291
- [x] `nixos/modules/services/networking/nsd.nix` (https://github.com/NixOS/nixpkgs/pull/121427) #299581
- [x] `nixos/modules/services/networking/wireguard.nix` (https://github.com/NixOS/nixpkgs/pull/121294)
- [x] `nixos/modules/services/networking/supplicant.nix` (https://github.com/NixOS/nixpkgs/pull/121395)
- [x] ~~`nixos/modules/services/networking/ircd-hybrid/ircd.conf`~~ (@Scriptkiddi) (not a nix config)
- [x] `nixos/modules/services/networking/searx.nix` (@rnhmjoj) #121512
- [x] `nixos/modules/services/networking/yggdrasil.nix` (@ehmry @gazally) #121968
- [x] `nixos/modules/services/networking/cjdns.nix` (@mkg20001 @Infinisil @elitak) #300519
- [x] `nixos/modules/services/networking/xl2tpd.nix` (@obadz) #302388
- [x] `nixos/modules/services/mail/mailman.nix` (https://github.com/NixOS/nixpkgs/issues/121293#issuecomment-830627372) #308092
- [x] `nixos/modules/services/mail/postsrsd.nix` (@gkleen @abbradar) #304340
- [x] `nixos/modules/services/cluster/kubernetes/pki.nix` (@ymatsiuk @saschagrunert @anmonteiro) #286032
- [x] `nixos/modules/config/swap.nix` (@nbraud @tokudan @roberth) #312516
- [x] `nixos/modules/security/acme.nix` and `nixos/modules/security/acme.xml` (https://github.com/NixOS/nixpkgs/pull/121750)
- [ ] `nixos/modules/virtualisation/digital-ocean-config.nix` (@eamsden) #308065
- [x] `nixos/modules/virtualisation/openstack-metadata-fetcher.nix` (https://github.com/NixOS/nixpkgs/pull/121449)
- [x] `nixos/modules/virtualisation/fetch-instance-ssh-keys.bash` (@talyz) 524aecf61e11663a3e841bee2e2b3a45a64ffdc2
- [x] `nixos/modules/virtualisation/ec2-metadata-fetcher.nix` (https://github.com/NixOS/nixpkgs/pull/121449)
- [x] `nixos/modules/virtualisation/azure-image.nix` (@colemickens @copumpkin) #266381
- [x] `nixos/modules/virtualisation/vagrant-guest.nix` (@joseph-long) #302909
- [x] `nixos/modules/virtualisation/ec2-data.nix` (@doshitan @edolstra) #304362
- [x] `nixos/modules/virtualisation/brightbox-image.nix` (@rbvermaa) #307461 #339790

EDIT: wording, to make clear that I did not check whether this actually causes a problem in all of the above cases

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121293
