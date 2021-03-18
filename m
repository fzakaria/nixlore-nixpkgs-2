From: "kaldonir" <kaldonir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: During nixos-rebuild: gitlab-runner.service is not active, cannot reload.
Date: Thu, 18 Mar 2021 11:05:17 +0000
Message-ID: <116735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116735
X-GitHub-Login: kaldonir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When enabling `services.gitlab-runner` on a host with `virtualisation.docker` enabled, a `nixos-rebuild` encounters errors if `docker.service` needs to be restarted and `gitlab-runner.service` needs to be reloaded.

I'm seeing the following behavior:

```
stopping the following units: [...], docker.service, docker.socket, [...]
NOT restarting the following changed units: [...]
activating the configuration...
setting up /etc...
restarting systemd...
setting up tmpfiles
reloading the following units: [...], gitlab-runner.service, [...]
gitlab-runner.service is not active, cannot reload.
restarting the following units: [...]
starting the following units: [...], docker.socket, [...]
```

`gitlab-runner.service` seems to be inactive because it requires `docker.service`, which has been stopped earlier. After the rebuild, `gitlab-runner.service` is started correctly.

**To Reproduce**

Not sure how to trigger this combination of restarts and reloads, but I see this regularly on a `nixos-rebuild`.

**Expected behavior**
`nixos-rebuild` should not try to reload services it (transitively) shut down earlier.

**Notify maintainers**
- @zimbatm for gitlab-runner
- not sure who is responsible for the reload/restart logic in `nixos/modules/system/activation/switch-to-configuration.pl`

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.97, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.03.2107.70717a337f7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - services.gitlab-runner
  - virtualisation.docker
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116735
