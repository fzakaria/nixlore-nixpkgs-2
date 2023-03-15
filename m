From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: fix allow_reboot
Date: Wed, 15 Mar 2023 09:40:22 +0000
Message-ID: <221251.c1469671208@nixpkgs.nixlore.dev>
In-Reply-To: <221251@nixpkgs.nixlore.dev>
References: <221251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221251#issuecomment-1469671208
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR I see now timeouts like this. This works on `nixpkgs-unstable`

```
server # [    6.901833] systemd-networkd[623]: eth1: Gained IPv6LL
server # [   18.918934] systemd[1]: Finished Wait for Network to be Configured.
server # [   18.919719] systemd[1]: Reached target Network is Online.



client # [   92.892184] systemd[1]: dev-hvc0.device: Job dev-hvc0.device/start timed out.
client # [   92.892933] systemd[1]: Timed out waiting for device /dev/hvc0.
client # [   92.893573] systemd[1]: Dependency failed for backdoor.service.
client # [   92.895177] systemd[1]: backdoor.service: Job backdoor.service/start failed with result 'dependency'.
client # [   92.896181] systemd[1]: dev-hvc0.device: Job dev-hvc0.device/start failed with result 'timeout'.
client # [   92.897031] systemd[1]: Reached target Multi-User System.
client # [   92.897593] systemd[1]: Startup finished in 2.118s (kernel) + 1min 30.776s (userspace) = 1min 32.894s.
server # [   92.896562] systemd[1]: dev-hvc0.device: Job dev-hvc0.device/start timed out.
server # [   92.897540] systemd[1]: Timed out waiting for device /dev/hvc0.
server # [   92.899102] systemd[1]: Dependency failed for backdoor.service.
server # [   92.899804] systemd[1]: backdoor.service: Job backdoor.service/start failed with result 'dependency'.
server # [   92.900800] systemd[1]: dev-hvc0.device: Job dev-hvc0.device/start failed with result 'timeout'.
server # [   92.901650] systemd[1]: Reached target Multi-User System.
server # [   92.902255] systemd[1]: Startup finished in 2.055s (kernel) + 1min 30.843s (userspace) = 1min 32.898s.
```
