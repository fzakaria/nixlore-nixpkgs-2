From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keepalived: deprecated empty `unicast_peer` section in keepalived.conf
Date: Wed, 27 Sep 2023 09:10:16 +0000
Message-ID: <257616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257616
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When `services.keepalived.vrrpInstances.<name>.unicastPeers` is left empty (eg. because multicast), the nixos service still generates an empty `unicast_peers` block in `keepalived.conf`, which causes a warning at startup:
```
A unicast keyword has been specified without any unicast peers. Defaulting to multicast. This usage is deprecated - please update your configuration.
```
The keepalived documentation also implies that such configuration is frowned upon:

From the [keepalived.conf man page](https://man.archlinux.org/man/keepalived.conf.5.en)):
> It is not possible to operate in unicast mode without any peers.
>
> Until v2.2.4 keepalived would silently operate in multicast mode
> if no peers were specified but a unicast keyword had been specified.

Since the warning may cause confusion and will definitely cause overly scrupulous people (I can't be the only one!) to waste their time investigating it, it's be nice to amend the keepalived.conf generation.

### Steps To Reproduce

1. Setup keepalived with multicast (ie. just don't specify any `unicastPeers` in one of the `vrrpInstances`)

and either:

2. start keepalived
3. check `journalctl -u keepalived.service -b`

or:

2. lookup the config file in `/etc/systemd/system/keepalived.service`
3. verify that it contains an empty `unicast_peer` section

### Expected behavior
No warnings starting up keepalived.service (or equivalently, no empty `unicast_peer` section in keepalived.conf)

### Notify maintainers

Is there no maintainer for keepalived? (I couldn't find one)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257616
